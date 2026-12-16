import Flutter
import UIKit
import AVFoundation

@objc(SharpsellPlugin)
public class SwiftSharpsellPlugin: NSObject, FlutterPlugin {
    //    var service: SmartSkillService?
    static var channel = FlutterMethodChannel()
    var documentInteractionController: UIDocumentInteractionController = UIDocumentInteractionController()

    /// UserDefaults key for local notification launch payload (written by AppDelegate, read by getStoredLaunchPayload).
    static let storedLaunchPayloadKey = "sharpsell_stored_local_notification_payload"

    /// Lets the host app react when the user leaves SharpSell or the session ends.
    ///
    /// SharpSell calls this with:
    /// - `"back"` when the user leaves the SDK and the host should return to
    ///   its current screen.
    /// - `"logout"` after the SharpSell session is cleared. The host should
    ///   show its login screen.
    /// - `sdk/` routes, such as `sdk/policy-details`, forwarded as-is.
    ///
    /// When a handler is set, the host owns navigation. When it is nil,
    /// SharpSell closes itself on `"back"` and `"logout"`.
    ///
    /// ```swift
    /// SwiftSharpsellPlugin.sdkRedirectHandler = { path in
    ///     if path == "back" {
    ///         self.openHostHome()
    ///     }
    /// }
    /// ```
    ///
    /// Pass nil to clear. Set this before open. Called on the main thread.
    /// Do not block or wait on another Sharpsell call inside the handler.
    public static var sdkRedirectHandler: ((String) -> Void)?

    /// Kept alive so Dart `sdk_redirect` calls reach [sdkRedirectHandler].
    static var sdkRedirectChannel: FlutterMethodChannel?

    public static func register(with registrar: FlutterPluginRegistrar) {
        SwiftSharpsellPlugin.channel = FlutterMethodChannel(name: "sharpsell", binaryMessenger: registrar.messenger())
        let instance = SwiftSharpsellPlugin()
        registrar.addMethodCallDelegate(instance, channel: channel)

        let redirectChannel = FlutterMethodChannel(
            name: "sharpsell_flutter_channel",
            binaryMessenger: registrar.messenger()
        )
        sdkRedirectChannel = redirectChannel
        redirectChannel.setMethodCallHandler { call, result in
            guard call.method == "sdk_redirect" else {
                result(FlutterMethodNotImplemented)
                return
            }
            let path = call.arguments as? String ?? ""
            guard let handler = sdkRedirectHandler else {
                result(false)
                return
            }
            handler(path)
            result(true)
        }
    }

    public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {

        switch call.method {

        case "shareVia":
            NSLog("Sharpsell - In method channel share via method")
            if let arguments = call.arguments as? [String: Any] {
                self.shareData(dict: arguments,result: result)
            } else {
                NSLog("Argumens passed on \(call.method) is not valid")
            }
            break
        case "navigate_back":
            UIApplication.dismissSharpSellIfNeeded()
            break
        case "check_iOS_topVC":
            if let viewController = UIApplication.topViewController() {
                if viewController.navigationController != nil {
                    NSLog("iOS Method Channel Top View controller returns TRUE");
                    result("true")
                } else {
                    NSLog("iOS Method Channel Top View controller returns FALSE");
                    result("false")
                }
            } else {
                NSLog("iOS Method Channel Top View controller returns FALSE");
                result("false")
            }
            break
        case "request_camera_permission":
            AVCaptureDevice.requestAccess(for: .video) { granted in
                if (granted){
                    print("Camera permission Granted")
                    result("true")
                }else {
                    print("Camera permission Not Granted")
                    result("false")
                }
            }
            break
        case "check_microphone_permission_status":
            NSLog("Sharpsell - Checking Microphone status")
            switch AVAudioSession.sharedInstance().recordPermission {
            case .granted:
                result("true")
            case .denied:
                result("false")
            case .undetermined:
                result("false")
            @unknown default:
                result("false")
            }

            break
        case "request_microphone_permission":
            NSLog("Sharpsell - Requesting microphone permission")
            switch AVAudioSession.sharedInstance().recordPermission {
            case .granted:
                result("true")
            case .denied:
                result("false")
            case .undetermined:
                AVAudioSession.sharedInstance().requestRecordPermission({ granted in
                    if (granted){
                        result("true")
                    }else {
                        result("false")
                    }
                })
            @unknown default:
                result("false")
            }

            break
        case "hide_navigation_bar":
            NSLog("Sharpsell - In method channel share via method")
            if UIApplication.topViewController() is FlutterViewController,
               let viewController = UIApplication.topViewController() {
                if let navigationViewController = viewController.navigationController {
                    navigationViewController.navigationBar.isHidden = true
                }
            }
            break
        case "is_lock_screen":
            let brightness = UIScreen.main.brightness
            result(brightness <= 0.0)
            break
        case "generatePdf":
            guard let args = call.arguments as? [String: Any],
                  let imagePaths = args["imagePaths"] as? [String],
                  let outputPath = args["outputPath"] as? String else {
                result(FlutterError(code: "INVALID_ARGUMENTS", message: "Invalid arguments received", details: nil))
                return
            }

            let pdfPath = self.createPdf(imagePaths: imagePaths, outputPath: outputPath)
            if pdfPath != nil {
                result(pdfPath)
            } else {
                result(FlutterError(code: "PDF_ERROR", message: "Failed to generate PDF", details: nil))
            }

            break
        case "openThirdPartyApp":
            guard let args = call.arguments as? [String: Any],
                  let urlScheme = args["urlScheme"] as? String else {
                result(FlutterError(code: "INVALID_ARGUMENTS", message: "Missing URL scheme", details: nil))
                return
            }

            var components = URLComponents(string: urlScheme)
            if let params = args["params"] as? [String: String] {
                components?.queryItems = params.map { URLQueryItem(name: $0.key, value: $0.value) }
            }

            if let url = components?.url {
                NSLog("Sharpsell - Skipping installation check, directly attempting to open URL: \(url)")
                UIApplication.shared.open(url, options: [:], completionHandler: { success in
                    if success {
                        NSLog("Sharpsell - App launched successfully (no installation check)")
                        result("App launched")
                    } else {
                        NSLog("Sharpsell - Failed to launch app (no installation check)")
                        result(FlutterError(code: "APP_LAUNCH_FAILED", message: "Failed to launch app", details: nil))
                    }
                })
            } else {
                result(FlutterError(code: "INVALID_URL", message: "Invalid URL scheme", details: nil))
            }
            break
        case "getAvailableStorage":
            do {
                let availableStorageInBytes = try self.getAvailableStorage()
                result(availableStorageInBytes)
            } catch {
                NSLog("Sharpsell - Error getting available storage: \(error.localizedDescription)")
                result(FlutterError(code: "STORAGE_ERROR",
                                  message: "Failed to get available storage: \(error.localizedDescription)",
                                  details: nil))
            }
            break
        case "getStoredLaunchPayload":
            let payload = UserDefaults.standard.string(forKey: SwiftSharpsellPlugin.storedLaunchPayloadKey)
            NSLog("[LocalNotif] getStoredLaunchPayload: returning payload=%@", payload != nil ? "length=\(payload!.count)" : "nil")
            if payload != nil {
                UserDefaults.standard.removeObject(forKey: SwiftSharpsellPlugin.storedLaunchPayloadKey)
            }
            result(payload)
            break
        case "clearStoredLaunchPayload":
            NSLog("[LocalNotif] clearStoredLaunchPayload: removing stored launch payload")
            UserDefaults.standard.removeObject(forKey: SwiftSharpsellPlugin.storedLaunchPayloadKey)
            result(true)
            break
        case let method where method.hasPrefix("binding."):
            if !BindingNativeHandler.shared.handle(call: call, result: result) {
                result(FlutterMethodNotImplemented)
            }
            break
        default:
            NSLog("Sharpsell - Method Channel \(call.method) is not implemented")
            result("Method Channel \(call.method) is not implemented")
        }
    }

    /**
     * Gets the available storage space in bytes for the device.
     *
     * This method queries the filesystem to determine how much free space is available.
     * It uses URLResourceKey to get accurate storage information including:
     * - Available capacity for important usage (prioritized storage)
     * - Falls back to standard available capacity if important usage is not available
     *
     * @return The available storage space in bytes as an Int64 value
     * @throws An error if unable to retrieve storage information
     */
    private func getAvailableStorage() throws -> Int64 {
        let fileURL = URL(fileURLWithPath: NSHomeDirectory() as String)

        do {
            let values = try fileURL.resourceValues(forKeys: [
                .volumeAvailableCapacityForImportantUsageKey,
                .volumeAvailableCapacityKey
            ])

            // Prefer availableCapacityForImportantUsage as it represents space available for user-critical operations
            if let availableCapacity = values.volumeAvailableCapacityForImportantUsage {
                NSLog("Sharpsell - Available storage (important usage): \(availableCapacity) bytes (\(availableCapacity / (1024 * 1024 * 1024)) GB)")
                return Int64(availableCapacity)
            } else if let availableCapacity = values.volumeAvailableCapacity {
                NSLog("Sharpsell - Available storage: \(availableCapacity) bytes (\(availableCapacity / (1024 * 1024 * 1024)) GB)")
                return Int64(availableCapacity)
            } else {
                throw NSError(domain: "SwiftSharpsellPlugin",
                            code: -1,
                            userInfo: [NSLocalizedDescriptionKey: "Unable to retrieve storage information"])
            }
        } catch {
            NSLog("Sharpsell - Error retrieving storage information: \(error.localizedDescription)")
            throw error
        }
    }
}


//MARK: - LeadGen Method channels Functions
extension SwiftSharpsellPlugin{

    private func createPdf(imagePaths: [String], outputPath: String) -> String? {
        // First, determine the maximum dimensions across all images
        var maxWidth: CGFloat = 0
        var maxHeight: CGFloat = 0

        for path in imagePaths {
            if let image = UIImage(contentsOfFile: path) {
                let imageSize = image.size
                maxWidth = max(maxWidth, imageSize.width)
                maxHeight = max(maxHeight, imageSize.height)
            }
        }

        // If no valid images found, return nil
        guard maxWidth > 0 && maxHeight > 0 else {
            print("Error: No valid images found or images have zero dimensions")
            return nil
        }

        // Create PDF renderer with dynamic bounds based on maximum image dimensions
        let pdfRenderer = UIGraphicsPDFRenderer(bounds: CGRect(x: 0, y: 0, width: maxWidth, height: maxHeight))

        let pdfData = pdfRenderer.pdfData { ctx in
            for path in imagePaths {
                if let image = UIImage(contentsOfFile: path) {
                    let imageSize = image.size
                    // Create a page with the actual image dimensions
                    ctx.beginPage(withBounds: CGRect(x: 0, y: 0, width: imageSize.width, height: imageSize.height), pageInfo: [:])
                    // Draw the image to fill the page bounds
                    image.draw(in: CGRect(x: 0, y: 0, width: imageSize.width, height: imageSize.height))
                }
            }
        }

        do {
            try pdfData.write(to: URL(fileURLWithPath: outputPath))
            return outputPath
        } catch {
            print("Error saving PDF: \(error)")
            return nil
        }
    }

    enum SocialShare: String {
        case whatsapp = "whats_app"
        case linkedIn = "linked_in"
        case twitter = "twitter"
    }

    func shareData(dict: [String: Any],result : FlutterResult) {

        guard let appName = dict["appName"] as? String else {
            NSLog("SharpSell - Error - Social share app name is not valid")
            return
        }

        if let appName = dict["appName"] as? String {
            let message = dict["shareText"] as? String ?? ""
            var shareMessage: String = ""
            var url:URL?
            if let formattedURL = URL(string: (dict["shareUrl"] as? String ?? "").replacingOccurrences(of: "&", with: "%26")) {
                url = formattedURL
                shareMessage = message.replacingOccurrences(of: "&", with: "%26") + "\n" + formattedURL.absoluteString
            } else {
                shareMessage = message.replacingOccurrences(of: "&", with: "%26") + "\n"
            }

            var appNotFound = false;

            switch appName {
            case SocialShare.whatsapp.rawValue://whatsapp
                let phone = dict["phone"] as? String ?? ""
                let appLink = "https://wa.me/\(phone)/?text=\(shareMessage)"
                let waLink = "whatsapp://send?text=abc"
                if let urlString = appLink.addingPercentEncoding(withAllowedCharacters: CharacterSet.urlQueryAllowed) {
                    if let appUrl = URL(string: urlString) {
                        NSLog("Share Massage --> : \(shareMessage)")
                        let waUrl = URL(string: waLink)
                        if (UIApplication.shared.canOpenURL(appUrl) && UIApplication.shared.canOpenURL(waUrl!)) {
                            print("opening url: \(appUrl)")
                            //                             UIApplication.shared.openURL(appUrl)
                            UIApplication.shared.open(appUrl, options: [:]) { success in
                                if success {
                                    // URL was opened successfully
                                    print("opening whatsapp url success: \(appUrl)")
                                } else {
                                    // Failed to open URL
                                    print("opening whatsapp url failed: \(appUrl)")
                                }
                            }
                        } else {
                            appNotFound = true;
                            print("Whatsapp not installed")
                        }
                    }
                }
            case SocialShare.linkedIn.rawValue:
                var urlComponents = URLComponents()
                urlComponents.scheme = "https"
                urlComponents.host = "www.linkedin.com"
                urlComponents.path = "/shareArticle"
                urlComponents.queryItems = [
                    URLQueryItem(name: "mini", value: "true"),
                    URLQueryItem(name: "url", value: url?.absoluteString),
                    URLQueryItem(name: "title", value: message)
                ]
               do {
                   if let appUrl = urlComponents.url {  // Safely unwrap using if let
                       if UIApplication.shared.canOpenURL(appUrl) {
                           print("opening url: \(appUrl)")
                           UIApplication.shared.open(appUrl, options: [:]) { success in
                               if success {
                                   print("opening linkedIn url success: \(appUrl)")
                               } else {
                                   print("opening linkedIn url failed: \(appUrl)")
                               }
                           }
                       } else {
                           appNotFound = true
                           print("LinkedIn not installed")
                       }
                   } else {
                       print("Failed to create URL from components")
                   }
               }catch {
                    print("Error occured")
                }

            case SocialShare.twitter.rawValue:
                var urlComponents = URLComponents()
                urlComponents.scheme = "https"
                urlComponents.host = "twitter.com"
                urlComponents.path = "/intent/tweet"
                urlComponents.queryItems = [
                    URLQueryItem(name: "text", value: message),
                    URLQueryItem(name: "url", value: url?.absoluteString)
                ]
                do {
                    if let appUrl = urlComponents.url {  // Safely unwrap using if let
                        if UIApplication.shared.canOpenURL(appUrl) {
                            print("opening url: \(appUrl)")
                            UIApplication.shared.open(appUrl, options: [:]) { success in
                                if success {
                                    print("opening twitter url success: \(appUrl)")
                                } else {
                                    print("opening twitter url failed: \(appUrl)")
                                }
                            }
                        } else {
                            appNotFound = true
                            print("LinkedIn not installed")
                        }
                    } else {
                        print("Failed to create URL from components")
                    }
                } catch {
                    print("Error occured")
                }
            default:
                break
            }
            if(appNotFound){
                result(FlutterError(code: "AppNotFound", message: "Selected app is not installed on this device", details: nil))
            }
        }
    }
}


//MARK: - TopViewController Helper
extension UIApplication {
    class func topViewController(base: UIViewController? = UIApplication.shared.keyWindow?.rootViewController) -> UIViewController? {
        if let nav = base as? UINavigationController {
            return topViewController(base: nav.visibleViewController)
        }
        if let tab = base as? UITabBarController {
            if let selected = tab.selectedViewController {
                return topViewController(base: selected)
            }
        }
        if let presented = base?.presentedViewController {
            return topViewController(base: presented)
        }
        return base
    }

    class func dismissSharpSellIfNeeded() {
        let flutter = topViewController() as? FlutterViewController
        if let navVc = flutter?.navigationController {
            navVc.interactivePopGestureRecognizer?.isEnabled = true
            navVc.popViewController(animated: true)
            return
        }
        if let flutter, flutter.presentingViewController != nil {
            flutter.dismiss(animated: true)
        }
    }
}

/// Flutter's registrant uses the ObjC plugin name. The Swift type stays
/// `SwiftSharpsellPlugin`; `@objc(SharpsellPlugin)` does not rename it for Swift.
public typealias SharpsellPlugin = SwiftSharpsellPlugin
