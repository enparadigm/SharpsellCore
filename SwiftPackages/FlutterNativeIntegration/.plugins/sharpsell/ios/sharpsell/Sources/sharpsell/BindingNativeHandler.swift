import Flutter
import UIKit
import MessageUI
import Security
import CoreTelephony

/// iOS MethodChannel handler for SIM / device binding (`binding.*`).
///
/// Owns the P-256 device key in Keychain / Secure Enclave, a per-install id in
/// Keychain, a best-effort SIM snapshot, and the SMS composer.
final class BindingNativeHandler: NSObject, MFMessageComposeViewControllerDelegate {
    static let shared = BindingNativeHandler()

    private let keyTag = "com.enparadigm.sharpsell.binding.devicekey"
    private let publicKeyFormat = "p256_uncompressed_point_base64"
    private let installIdAccount = "sharpsell.binding.installationId"
    private var smsResult: FlutterResult?

    /// Dispatches a `binding.*` MethodChannel call.
    ///
    /// Returns `false` when the method is not a binding call so the plugin can
    /// continue. Returns `true` after handling, including native errors.
    /// `binding.isAirplaneMode` is always `false`; iOS does not expose that flag.
    func handle(call: FlutterMethodCall, result: @escaping FlutterResult) -> Bool {
        if !call.method.hasPrefix("binding.") {
            return false
        }
        switch call.method {
        case "binding.getSimSnapshot":
            result(simSnapshot())
            return true
        case "binding.isAirplaneMode":
            result(false)
            return true
        case "binding.openSmsComposer":
            let args = call.arguments as? [String: Any]
            openSms(
                destination: args?["destination"] as? String ?? "",
                body: args?["body"] as? String ?? "",
                result: result
            )
            return true
        case "binding.ensureDeviceKeyPair":
            do {
                try ensureKey()
                result(nil)
            } catch {
                result(FlutterError(code: "BINDING_NATIVE", message: error.localizedDescription, details: nil))
            }
            return true
        case "binding.getDevicePublicKey":
            do {
                result(try publicKeyBase64())
            } catch {
                result(FlutterError(code: "BINDING_NATIVE", message: error.localizedDescription, details: nil))
            }
            return true
        case "binding.getDevicePublicKeyFormat":
            result(publicKeyFormat)
            return true
        case "binding.signNonce":
            let nonce = (call.arguments as? [String: Any])?["nonce"] as? String ?? ""
            do {
                result(try sign(nonce: nonce))
            } catch {
                result(FlutterError(code: "BINDING_NATIVE", message: error.localizedDescription, details: nil))
            }
            return true
        case "binding.installationId":
            result(installationId())
            return true
        default:
            return false
        }
    }

    /// Presents `MFMessageComposeViewController` with `destination` and `body`.
    /// Completes the Flutter result from `messageComposeViewController`.
    private func openSms(destination: String, body: String, result: @escaping FlutterResult) {
        guard MFMessageComposeViewController.canSendText() else {
            result("failed")
            return
        }
        smsResult = result
        let composer = MFMessageComposeViewController()
        composer.messageComposeDelegate = self
        composer.recipients = destination.isEmpty ? nil : [destination]
        composer.body = body
        DispatchQueue.main.async {
            UIApplication.topViewController()?.present(composer, animated: true)
        }
    }

    /// Maps send / cancel / fail to `"sent"` / `"cancelled"` / `"failed"` for Dart.
    func messageComposeViewController(
        _ controller: MFMessageComposeViewController,
        didFinishWith result: MessageComposeResult
    ) {
        controller.dismiss(animated: true)
        let value: String
        switch result {
        case .sent:
            value = "sent"
        case .cancelled:
            value = "cancelled"
        default:
            value = "failed"
        }
        smsResult?(value)
        smsResult = nil
    }

    /// Best-effort presence. Cached provider keys often remain after SIM
    /// removal with placeholder CTCarrier values (`--` / `65535`). Count a
    /// service only if it has real carrier fields or an active radio.
    /// Cannot tell physical SIM from eSIM.
    private func simSnapshot() -> [[String: Any]] {
        let networkInfo = CTTelephonyNetworkInfo()
        let providers = networkInfo.serviceSubscriberCellularProviders ?? [:]
        let radios = networkInfo.serviceCurrentRadioAccessTechnology ?? [:]
        var serviceIds = Array(Set(providers.keys).union(radios.keys))
        serviceIds.sort()

        var slots: [[String: Any]] = []
        for serviceId in serviceIds {
            let carrier = providers[serviceId]
            let name = cleanedCarrierField(carrier?.carrierName)
            let mcc = cleanedCarrierField(carrier?.mobileCountryCode)
            let mnc = cleanedCarrierField(carrier?.mobileNetworkCode)
            let iso = cleanedCarrierField(carrier?.isoCountryCode)
            let hasRadio = radios[serviceId] != nil
            let hasIdentity = name != nil || mcc != nil || mnc != nil || iso != nil
            guard hasRadio || hasIdentity else { continue }

            let index = slots.count
            var slot: [String: Any] = [
                "subscriptionId": index,
                "slotIndex": index,
                "isEmbedded": false,
            ]
            if let name {
                slot["carrier"] = name
                slot["displayName"] = name
            } else {
                slot["displayName"] = serviceId
            }
            if let mcc {
                slot["mcc"] = mcc
            }
            if let mnc {
                slot["mnc"] = mnc
            }
            slots.append(slot)
        }
        return slots
    }

    /// Drops empty CTCarrier placeholders (`--`, `65535`).
    private func cleanedCarrierField(_ value: String?) -> String? {
        guard let value = value?.trimmingCharacters(in: .whitespacesAndNewlines),
              !value.isEmpty,
              value != "--",
              value != "65535" else {
            return nil
        }
        return value
    }

    /// Keychain application tag for the device private key.
    private func tagData() -> Data {
        Data(keyTag.utf8)
    }

    /// Creates the P-256 sign-only device key if it is not already in Keychain.
    /// Prefers Secure Enclave, then falls back to a software key. Survives logout
    /// and, on iOS, delete+reinstall because Keychain is not wiped with the app.
    private func ensureKey() throws {
        if loadPrivateKey() != nil {
            return
        }
        var error: Unmanaged<CFError>?
        let access = SecAccessControlCreateWithFlags(
            nil,
            kSecAttrAccessibleWhenUnlockedThisDeviceOnly,
            [.privateKeyUsage],
            &error
        )
        var attributes: [String: Any] = [
            kSecAttrKeyType as String: kSecAttrKeyTypeECSECPrimeRandom,
            kSecAttrKeySizeInBits as String: 256,
            kSecPrivateKeyAttrs as String: [
                kSecAttrIsPermanent: true,
                kSecAttrApplicationTag: tagData(),
                kSecAttrAccessControl: access as Any,
            ],
        ]
        attributes[kSecAttrTokenID as String] = kSecAttrTokenIDSecureEnclave
        var status = SecKeyCreateRandomKey(attributes as CFDictionary, &error)
        if status == nil {
            attributes.removeValue(forKey: kSecAttrTokenID as String)
            status = SecKeyCreateRandomKey(attributes as CFDictionary, &error)
        }
        if status == nil {
            throw NSError(domain: "BindingNative", code: -1, userInfo: [
                NSLocalizedDescriptionKey: error?.takeRetainedValue().localizedDescription ?? "Keygen failed",
            ])
        }
    }

    /// Loads the device private key, or `nil` if it has not been created.
    private func loadPrivateKey() -> SecKey? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassKey,
            kSecAttrApplicationTag as String: tagData(),
            kSecAttrKeyType as String: kSecAttrKeyTypeECSECPrimeRandom,
            kSecReturnRef as String: true,
        ]
        var item: CFTypeRef?
        let status = SecItemCopyMatching(query as CFDictionary, &item)
        guard status == errSecSuccess else { return nil }
        return (item as! SecKey)
    }

    /// Device public key as Base64 uncompressed P-256 point
    /// (`p256_uncompressed_point_base64`). Throws if `ensureKey` has not run.
    private func publicKeyBase64() throws -> String {
        guard let privateKey = loadPrivateKey(),
              let publicKey = SecKeyCopyPublicKey(privateKey) else {
            throw NSError(domain: "BindingNative", code: -2, userInfo: [
                NSLocalizedDescriptionKey: "Device key missing",
            ])
        }
        var error: Unmanaged<CFError>?
        guard let data = SecKeyCopyExternalRepresentation(publicKey, &error) as Data? else {
            throw NSError(domain: "BindingNative", code: -3, userInfo: [
                NSLocalizedDescriptionKey: error?.takeRetainedValue().localizedDescription ?? "Export failed",
            ])
        }
        return data.base64EncodedString()
    }

    /// ECDSA SHA-256 over the UTF-8 `nonce`. Returns Base64 ASN.1 DER
    /// (`ecdsaSignatureMessageX962SHA256`), same encoding Android sends.
    private func sign(nonce: String) throws -> String {
        guard let privateKey = loadPrivateKey() else {
            throw NSError(domain: "BindingNative", code: -2, userInfo: [
                NSLocalizedDescriptionKey: "Device key missing",
            ])
        }
        var error: Unmanaged<CFError>?
        // X9.62 is ASN.1 DER, the same encoding Android now sends.
        guard let signature = SecKeyCreateSignature(
            privateKey,
            .ecdsaSignatureMessageX962SHA256,
            Data(nonce.utf8) as CFData,
            &error
        ) as Data? else {
            throw NSError(domain: "BindingNative", code: -4, userInfo: [
                NSLocalizedDescriptionKey: error?.takeRetainedValue().localizedDescription ?? "Sign failed",
            ])
        }
        return signature.base64EncodedString()
    }

    /// Stable 16-character install id in Keychain (same Crockford-style alphabet
    /// as Android). Created once and reused; iOS Keychain keeps it across
    /// delete+reinstall.
    private func installationId() -> String {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: installIdAccount,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne,
        ]
        var item: CFTypeRef?
        if SecItemCopyMatching(query as CFDictionary, &item) == errSecSuccess,
           let data = item as? Data,
           let existing = String(data: data, encoding: .utf8),
           !existing.isEmpty {
            return existing
        }
        let alphabet = Array("ABCDEFGHJKLMNPQRSTUVWXYZ23456789")
        let created = String((0..<16).map { _ in alphabet.randomElement()! })
        let add: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrAccount as String: installIdAccount,
            kSecValueData as String: Data(created.utf8),
            kSecAttrAccessible as String: kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly,
        ]
        SecItemAdd(add as CFDictionary, nil)
        return created
    }
}
