package com.enparadigm.sharpsell

import android.Manifest
import android.app.Activity
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.provider.Settings
import android.security.keystore.KeyGenParameterSpec
import android.security.keystore.KeyProperties
import android.telephony.SubscriptionManager
import android.util.Base64
import android.util.Log
import androidx.core.content.ContextCompat
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.security.KeyPairGenerator
import java.security.KeyStore
import java.security.PrivateKey
import java.security.SecureRandom
import java.security.Signature
import java.security.spec.ECGenParameterSpec

/**
 * Android MethodChannel handler for SIM / device binding (`binding.*`).
 *
 * Owns the P-256 device key in Android Keystore, a per-install id in
 * SharedPreferences, optional SIM snapshot, and the SMS composer intent.
 */
object BindingNativeHandler {
    private const val TAG = "BindingNative"
    private const val KEY_ALIAS = "sharpsell_binding_ec_key"
    private const val ANDROID_KEYSTORE = "AndroidKeyStore"
    private const val PUBLIC_KEY_FORMAT = "x509_spki_der_base64"
    private const val PREFS = "sharpsell_binding"
    private const val INSTALLATION_ID = "installation_id"

    /**
     * Dispatches a `binding.*` MethodChannel call.
     *
     * Returns `false` when the method is not a binding call so [SharpsellPlugin]
     * can continue. Returns `true` after handling, including native errors.
     */
    fun handle(
        call: MethodCall,
        result: MethodChannel.Result,
        activity: Activity?,
        context: Context?,
    ): Boolean {
        val ctx = context ?: activity
        if (!call.method.startsWith("binding.")) {
            return false
        }
        if (ctx == null) {
            result.error("NO_CONTEXT", "Binding native context missing", null)
            return true
        }
        return try {
            when (call.method) {
                "binding.getSimSnapshot" -> {
                    result.success(getSimSnapshot(ctx))
                    true
                }
                "binding.isAirplaneMode" -> {
                    val on = Settings.Global.getInt(
                        ctx.contentResolver,
                        Settings.Global.AIRPLANE_MODE_ON,
                        0,
                    ) == 1
                    result.success(on)
                    true
                }
                "binding.openSmsComposer" -> {
                    val destination = call.argument<String>("destination") ?: ""
                    val body = call.argument<String>("body") ?: ""
                    if (activity == null) {
                        result.error("NO_ACTIVITY", "Cannot open SMS composer", null)
                    } else {
                        val intent = Intent(Intent.ACTION_SENDTO).apply {
                            data = Uri.parse("smsto:$destination")
                            putExtra("sms_body", body)
                        }
                        activity.startActivity(intent)
                        result.success("opened")
                    }
                    true
                }
                "binding.ensureDeviceKeyPair" -> {
                    ensureKey()
                    result.success(null)
                    true
                }
                "binding.getDevicePublicKey" -> {
                    result.success(getPublicKey())
                    true
                }
                "binding.getDevicePublicKeyFormat" -> {
                    result.success(PUBLIC_KEY_FORMAT)
                    true
                }
                "binding.signNonce" -> {
                    val nonce = call.argument<String>("nonce") ?: ""
                    result.success(sign(nonce))
                    true
                }
                "binding.installationId" -> {
                    result.success(installationId(ctx))
                    true
                }
                else -> false
            }
        } catch (e: Exception) {
            Log.e(TAG, "binding native error ${call.method}", e)
            result.error("BINDING_NATIVE", e.message, null)
            true
        }
    }

    /**
     * Active SIM slots as maps for Dart (`subscriptionId`, `slotIndex`, carrier,
     * MCC/MNC, etc.). Empty when `READ_PHONE_STATE` is missing or there is no
     * [SubscriptionManager] data.
     */
    private fun getSimSnapshot(context: Context): List<Map<String, Any?>> {
        if (ContextCompat.checkSelfPermission(context, Manifest.permission.READ_PHONE_STATE)
            != PackageManager.PERMISSION_GRANTED
        ) {
            return emptyList()
        }
        val manager = context.getSystemService(Context.TELEPHONY_SUBSCRIPTION_SERVICE)
            as? SubscriptionManager ?: return emptyList()
        val infos = manager.activeSubscriptionInfoList ?: return emptyList()
        return infos.map { info ->
            val mcc = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                info.mccString
            } else {
                @Suppress("DEPRECATION")
                info.mcc.toString()
            }
            val mnc = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
                info.mncString
            } else {
                @Suppress("DEPRECATION")
                info.mnc.toString()
            }
            val map = mutableMapOf<String, Any?>(
                "subscriptionId" to info.subscriptionId,
                "slotIndex" to info.simSlotIndex,
                "carrier" to info.carrierName?.toString(),
                "mcc" to mcc,
                "mnc" to mnc,
                "displayName" to info.displayName?.toString(),
                "isEmbedded" to info.isEmbedded,
            )
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
                map["portIndex"] = info.portIndex
            }
            map
        }
    }

    /**
     * Creates the P-256 sign-only device key if it is not already in Keystore.
     * Prefers StrongBox, then falls back to TEE. Survives logout; cleared on
     * uninstall with the rest of Keystore.
     */
    private fun ensureKey() {
        val keyStore = KeyStore.getInstance(ANDROID_KEYSTORE).apply { load(null) }
        if (keyStore.containsAlias(KEY_ALIAS)) return

        /** Generate the EC key; [strongBox] is StrongBox when the API supports it. */
        fun generate(strongBox: Boolean) {
            val spec = KeyGenParameterSpec.Builder(
                KEY_ALIAS,
                KeyProperties.PURPOSE_SIGN,
            )
                .setAlgorithmParameterSpec(ECGenParameterSpec("secp256r1"))
                .setDigests(KeyProperties.DIGEST_SHA256)
                .setUserAuthenticationRequired(false)
                .apply {
                    if (strongBox && Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
                        setIsStrongBoxBacked(true)
                    }
                }
                .build()
            val generator = KeyPairGenerator.getInstance(
                KeyProperties.KEY_ALGORITHM_EC,
                ANDROID_KEYSTORE,
            )
            generator.initialize(spec)
            generator.generateKeyPair()
        }

        try {
            generate(strongBox = true)
        } catch (e: Exception) {
            Log.w(TAG, "StrongBox unavailable, using TEE", e)
            generate(strongBox = false)
        }
    }

    /**
     * Device public key as Base64 X.509 SubjectPublicKeyInfo DER
     * (`x509_spki_der_base64`). Throws if [ensureKey] has not run.
     */
    private fun getPublicKey(): String {
        val keyStore = KeyStore.getInstance(ANDROID_KEYSTORE).apply { load(null) }
        val certificate = keyStore.getCertificate(KEY_ALIAS)
            ?: throw IllegalStateException("Device key missing")
        return Base64.encodeToString(certificate.publicKey.encoded, Base64.NO_WRAP)
    }

    /**
     * ECDSA SHA-256 over the UTF-8 [nonce]. Always returns Base64 ASN.1 DER
     * (Keystore sometimes yields raw `r||s`; [ecdsaSignatureToDer] normalizes it).
     */
    private fun sign(nonce: String): String {
        val keyStore = KeyStore.getInstance(ANDROID_KEYSTORE).apply { load(null) }
        val privateKey = keyStore.getKey(KEY_ALIAS, null) as PrivateKey
        val signature = Signature.getInstance("SHA256withECDSA")
        signature.initSign(privateKey)
        signature.update(nonce.toByteArray(Charsets.UTF_8))
        val raw = signature.sign()
        // Keystore may return raw r||s. Backend and iOS both use ASN.1 DER.
        val der = ecdsaSignatureToDer(raw)
        return Base64.encodeToString(der, Base64.NO_WRAP)
    }

    /**
     * P-256 Keystore signatures are 64-byte raw r||s. ASN.1 DER is a SEQUENCE of
     * two INTEGERs. A signature that is already DER is returned unchanged.
     */
    internal fun ecdsaSignatureToDer(signature: ByteArray): ByteArray {
        if (signature.size != 64) {
            if (signature.isNotEmpty() && signature[0] == 0x30.toByte()) return signature
            throw IllegalStateException("Unexpected ECDSA signature length ${signature.size}")
        }
        val r = derInteger(signature.copyOfRange(0, 32))
        val s = derInteger(signature.copyOfRange(32, 64))
        val bodyLength = r.size + s.size
        val sequence = ByteArray(2 + bodyLength)
        sequence[0] = 0x30
        sequence[1] = bodyLength.toByte()
        System.arraycopy(r, 0, sequence, 2, r.size)
        System.arraycopy(s, 0, sequence, 2 + r.size, s.size)
        return sequence
    }

    /** Encodes one ECDSA integer as a DER INTEGER (strip leading zeros, pad if high bit set). */
    private fun derInteger(component: ByteArray): ByteArray {
        var start = 0
        while (start < component.size - 1 && component[start] == 0.toByte()) start++
        val pad = if (component[start].toInt() and 0x80 != 0) 1 else 0
        val length = component.size - start + pad
        val encoded = ByteArray(2 + length)
        encoded[0] = 0x02
        encoded[1] = length.toByte()
        if (pad == 1) encoded[2] = 0
        System.arraycopy(component, start, encoded, 2 + pad, component.size - start)
        return encoded
    }

    /**
     * Stable 16-character install id in SharedPreferences. Created once and
     * reused until the app is uninstalled (prefs and Keystore are then wiped).
     */
    private fun installationId(context: Context): String {
        val prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
        val existing = prefs.getString(INSTALLATION_ID, null)
        if (!existing.isNullOrEmpty()) return existing
        val alphabet = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789"
        val rng = SecureRandom()
        val created = CharArray(16) { alphabet[rng.nextInt(alphabet.length)] }.concatToString()
        prefs.edit().putString(INSTALLATION_ID, created).apply()
        return created
    }
}
