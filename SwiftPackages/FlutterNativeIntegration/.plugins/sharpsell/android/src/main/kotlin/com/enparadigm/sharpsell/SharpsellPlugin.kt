package com.enparadigm.sharpsell

import android.os.Looper
import android.os.StatFs
import io.flutter.embedding.android.FlutterActivity
import java.net.URLEncoder

import io.flutter.embedding.engine.FlutterEngine

import io.flutter.embedding.engine.FlutterEngineCache

import io.flutter.embedding.engine.dart.DartExecutor
import android.os.Bundle
import com.moengage.pushbase.push.PushMessageListener

import com.moengage.inapp.listeners.OnClickActionListener
import com.moengage.inapp.model.*
import com.moengage.inapp.model.actions.*
import com.moengage.inapp.MoEInAppHelper

import android.util.Log
import android.content.ContentResolver
import android.webkit.MimeTypeMap

import android.app.Activity
import android.app.Application
import android.app.KeyguardManager
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.app.NotificationManager
import android.content.Context
import android.os.PowerManager
import android.view.WindowManager
import android.database.Cursor
import androidx.annotation.NonNull
import androidx.annotation.RequiresApi
import androidx.core.app.NotificationManagerCompat
import androidx.core.content.FileProvider
import com.moengage.pushbase.MoEPushHelper
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.embedding.engine.plugins.activity.ActivityAware
import io.flutter.embedding.engine.plugins.activity.ActivityPluginBinding
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result
import java.io.File
import java.util.*
import org.json.JSONObject
import com.moengage.plugin.base.push.PluginPushCallback

import com.moengage.core.DataCenter
import com.moengage.core.LogLevel
import com.moengage.core.MoEngage
import com.moengage.core.config.FcmConfig
import com.moengage.core.config.LogConfig
import com.moengage.core.config.NotificationConfig
import com.moengage.core.config.PushKitConfig
import com.moengage.core.model.SdkState
import com.moengage.flutter.MoEInitializer
import android.os.Handler
import android.app.DownloadManager
import android.os.Environment
import java.io.FileOutputStream
import android.content.ContentValues
import android.graphics.BitmapFactory
import android.graphics.Paint
import android.graphics.pdf.PdfDocument
import android.provider.MediaStore
import android.provider.Settings
import java.io.IOException

/** SmartsellPlugin */
class SharpsellPlugin : FlutterPlugin, MethodCallHandler, ActivityAware {
    /// The MethodChannel that will the communication between Flutter and native Android
    ///
    /// This local reference serves to register the plugin with the Flutter Engine and unregister it
    /// when the Flutter Engine is detached from the Activity
    private lateinit var channel: MethodChannel
    private var context: Context? = null
    private var activity: Activity? = null
    private val tag = "SharpsellPlugin"
    val LOG_TAG = "SHARPSELL_MOENGAGE"


    override fun onAttachedToEngine(@NonNull flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
        channel = MethodChannel(flutterPluginBinding.binaryMessenger, "sharpsell")
        this.context = flutterPluginBinding.applicationContext
        channel.setMethodCallHandler(this)
    }

    @RequiresApi(Build.VERSION_CODES.KITKAT)
    override fun onMethodCall(@NonNull call: MethodCall, @NonNull result: Result) {
        if (call.method == "getPlatformVersion") {
            result.success("Android ${android.os.Build.VERSION.RELEASE}")
        } else if (call.method == "initializeMoengage") {
            val moengageAppId: String? = call.argument<String>("moEngageAppId")
            if (moengageAppId != null) {

                var id = 0
                id = (context as Application).getResources()
                    .getIdentifier(
                        "sharpsell_client_icon",
                        "drawable",
                        (context as Application).getPackageName()
                    );
                if (id == 0) {
                    id = R.drawable.sharpsell_notification_icon;
                }

                val moEngage: MoEngage.Builder =
                    MoEngage.Builder(context as Application, moengageAppId, DataCenter.DATA_CENTER_1)
                        .configureLogs(LogConfig(LogLevel.VERBOSE, false))
                        .configureFcm(FcmConfig(true))
                        .configureNotificationMetaData(
                            NotificationConfig(
                                // notificationManager.notify(1, b.build());
                                id,
                                0,
                            )
                        )
                //    .configurePushKit(PushKitConfig(true))

                MoEInitializer.initialiseDefaultInstance(
                    context as Application,
                    moEngage,
                    SdkState.ENABLED
                )

//                MoEPushHelper.getInstance().registerMessageListener(object : PluginPushCallback() {
//                    override fun onNotificationClick(activity: Activity, payload: Bundle) {
//                        super.onNotificationClick(activity, payload)
//                        android.util.Log.e("MOENGAGE2", "onNotificationClick: ")
//                    }
//                })
//                MoEPushHelper.getInstance().registerMessageListener(object : PushMessageListener() {
//
//                    override fun onNotificationClick(activity: Activity, payload: Bundle) {
//                        super.onNotificationClick(activity, payload) // TODO disable if want to handle redirection
//                        Log.e("MOENGAGE2 ", "Native -> onNotificationClick => "+ bundleToMap(payload))
////                        notifyNotificationHandler(bundleToMap(payload))
//                    }
//
//                    override fun handleCustomAction(context: Context, payload: String) {
//                        super.handleCustomAction(context, payload)
//                        Log.e("MOENGAGE2", "Native -> handleCustomAction "+ payload.toString())
//                    }
//                })
            }
            result.success("successfully initialised")
        } else if (call.method == "moEngageAttachNativeActivity") {
            // InAppHandlerImpl.onStart is no longer callable. showInApp is the public
            // way to bind the current activity for in-app campaigns.
            val host = activity ?: context
            if (host != null) {
                MoEInAppHelper.getInstance().showInApp(host)
                result.success(true)
            } else {
                result.success(false)
            }
        } else if (call.method == "inapp_click") {
            MoEInAppHelper.getInstance().setClickActionListener(object : OnClickActionListener {

                override fun onClick(clickData: ClickData): Boolean {
                    Log.d(LOG_TAG, "INAPP ONCLICK WORKED")
                    var action = clickData.action;
                    if (action is NavigationAction) {
                        Log.d(LOG_TAG, action.navigationUrl);
                        val intent = Intent(Intent.ACTION_VIEW, Uri.parse(action.navigationUrl))
                        activity?.startActivity(intent)
                    }
                    // return true if the application is handling else false
                    return true
                }
            })
            result.success("in app click successfully initialised")
        } else if (call.method == "clear_notification") {
            if (context != null) {
                var notificationId = call.arguments as Int
                var notificationManager =
                    context!!.getSystemService(Context.NOTIFICATION_SERVICE) as NotificationManager
                notificationManager.cancel(notificationId)
            }
            result.success(true)
        } else if (call.method == "disable_screenshot") {
            var disable = call.arguments as Boolean
            if (disable) {
                activity?.window?.addFlags(WindowManager.LayoutParams.FLAG_SECURE);
            } else {
                activity?.window?.clearFlags(WindowManager.LayoutParams.FLAG_SECURE);
            }
            result.success(true)
        } else if (call.method == "is_lock_screen") {
            val keyguardManager =
                context?.getSystemService(Context.KEYGUARD_SERVICE) as? KeyguardManager
            val powerManager =
                context?.getSystemService(Context.POWER_SERVICE) as? PowerManager

            val isKeyguardLocked = keyguardManager?.isKeyguardLocked ?: false
            val isInteractive = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.KITKAT_WATCH) {
                powerManager?.isInteractive ?: true
            } else {
                @Suppress("DEPRECATION")
                powerManager?.isScreenOn ?: true
            }
            result.success(isKeyguardLocked || !isInteractive)
        } else if (call.method == "shareVia") {
            if (call.hasArgument("appName")) {
                val appName: String? = call.argument<String>("appName")
                var shareText: String? = call.argument<String>("shareText")
                val hasFile: Boolean = call.hasArgument("shareFile")
                val hasUrl: Boolean = call.hasArgument("shareUrl")
                if (hasUrl) {
                    shareText += "\n" + call.argument("shareUrl")
                }
                var hasApp = false
                var notSupportedApp = false
                try {
                    assert(appName != null)
                    var shareIntent = Intent(Intent.ACTION_SEND)
                    shareIntent.putExtra(Intent.EXTRA_TEXT, shareText)
                    val pm: PackageManager = activity!!.packageManager
                    shareIntent.type = "text/plain"
                    val lract =
                        pm.queryIntentActivities(shareIntent, PackageManager.MATCH_DEFAULT_ONLY)
                    var packageName = ""
                    when (appName) {
                        "twitter" -> {
                            packageName = "com.twitter"
                            if (hasFile) {
                                val file =
                                    File(Objects.requireNonNull(call.argument<Any>("shareFile")) as String?)
                                shareIntent.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
                                shareIntent.type = "*/*"
                                val fileUrl = FileProvider.getUriForFile(
                                    activity!!,
                                    activity!!.packageName + ".sharpsell.provider",
                                    file
                                )
                                shareIntent.putExtra(Intent.EXTRA_STREAM, fileUrl)
                            }
                        }

                        "linked_in" -> {
                            packageName = "com.linkedin"
                        }

                        "whats_app" -> {
                            packageName = "com.whatsapp"
                            if (hasFile) {
                                val file =
                                    File(Objects.requireNonNull(call.argument<Any>("shareFile")) as String?)
                                shareIntent.addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
                                val fileUrl = FileProvider.getUriForFile(
                                    activity!!,
                                    activity!!.packageName + ".sharpsell.provider",
                                    file
                                )
                                shareIntent.type = getMimeType(fileUrl)
                                val phone: String? = call.argument<String>("phone")
                                if (phone != null && phone.isNotEmpty()) {
                                    shareIntent.putExtra("jid", "$phone@s.whatsapp.net");
                                }
                                shareIntent.putExtra(Intent.EXTRA_STREAM, fileUrl)
                            } else {
                                try {
                                    shareIntent = Intent(Intent.ACTION_VIEW)
                                    val phone: String? = call.argument<String>("phone")
                                    val message: String =
                                        call.argument<String>("shareText") ?: ""
                                    val url =
                                        "https://wa.me/$phone" + "?text=" + URLEncoder.encode(
                                            message,
                                            "utf-8"
                                        )
                                    shareIntent.setPackage("com.whatsapp")
                                    shareIntent.data = Uri.parse(url)
                                } catch (e: Exception) {
                                    e.printStackTrace()
                                }
                            }
                        }

                        else -> notSupportedApp = true
                    }
                    if (notSupportedApp) {
                        result.error(
                            "NotSupported",
                            "Selected app is not supported",
                            "Selected app is not supported"
                        )
                    } else {
                        for (ri in lract) {
                            if (ri.activityInfo.name.contains(packageName)) {
                                shareIntent.setPackage(ri.activityInfo.packageName)
                                hasApp = true
                                break
                            }
                        }
                        if (hasApp) {
                            result.success("success")
                            activity!!.startActivity(
                                Intent.createChooser(
                                    shareIntent,
                                    "Choose one"
                                )
                            )
                        } else {
                            result.error(
                                "AppNotFound",
                                "Selected app is not installed on this device",
                                "Selected app is not installed on this device"
                            )
                        }
                    }
                } catch (e: Exception) {
                    Log.d("LeadGen", "Exception message - $e")
                    result.error("Error", "Unknown error", " Exception : $e")
                }
            } else {
                result.error("MissingData", "Please Send App Name", "Please Send App Name")
            }
        } else if (call.method == "get_data_from_scp") {
            val jsonObject = JSONObject(call.arguments as String)
            if (!(jsonObject.has("packageId") && jsonObject.has("scpUri") && jsonObject.has("accessObjectKey")
                        && jsonObject.getString("packageId") != null && jsonObject.getString("scpUri") != null
                        && jsonObject.getString("accessObjectKey") != null)
            ) {
                return result.error(
                    "ImproperParameters",
                    "The parameters provide are missing or not in proper format",
                    "The parameters provide are missing or not in proper format"
                )
            }
            val pm: PackageManager = activity!!.packageManager
            val isInstalled: Boolean =
                isPackageInstalled(context!!, jsonObject["packageId"] as String)
            if (isInstalled) {
                // SCP - Session Content Provider
                val cursor: Cursor? = context!!.getContentResolver().query(
                    Uri.parse(jsonObject["scpUri"] as String),
                    null, null, null, null
                )
                val accessObjectString: String =
                    cursor!!.getExtras().getString(jsonObject["accessObjectKey"] as String)
                        .toString()

                return result.success(accessObjectString)
            } else {
                return result.error(
                    "AppNotFound",
                    "Specified app is not installed on this device",
                    "Specified app is not installed on this device"
                )
            }
        } else if (call.method == "downloadFile") {
            val url = call.argument<String>("url")
            val fileName = call.argument<String>("fileName")
            if (url != null && fileName != null) {
                val downloadId = downloadFileFromUrl(url, fileName)
                result.success(downloadId)
            } else {
                result.error("INVALID_ARGUMENTS", "URL or File Name is null", null)
            }
        } else if (call.method == "downloadFileFromBytes") {
            val fileName = call.argument<String>("fileName")
            val bytes = call.argument<ByteArray>("bytes")
            if (fileName != null && bytes != null) {
                val downloadId = downloadFileFromBytes(fileName, bytes)
                result.success(downloadId)
            } else {
                result.error("INVALID_ARGUMENTS", "Bytes or File Name is null", null)
            }
        } else if (call.method == "generatePdf") {
            val imagePaths: List<String>? = call.argument("imagePaths")
            val outputPath: String? = call.argument("outputPath")

            if (imagePaths != null && outputPath != null) {
                Handler(Looper.getMainLooper()).post {
                    val pdfPath = generatePdf(imagePaths, outputPath)
                    if (pdfPath != null) {
                        result.success(pdfPath)
                    } else {
                        result.error("PDF_ERROR", "Failed to generate PDF", null)
                    }
                }
            } else {
                result.error("INVALID_ARGUMENTS", "Invalid arguments received", null)
            }
        } else if (call.method == "shareViaWhatsApp") {
            val filePath = call.argument<String>("imagePath")
            val text = call.argument<String>("text")
            val phoneNumber = call.argument<String>("phoneNumber")

            if (filePath != null && text != null && phoneNumber != null) {
                try {

                    val file = File(filePath)
                    val fileUri: Uri = FileProvider.getUriForFile(
                        activity!!,
                        activity!!.packageName + ".sharpsell.provider",
                        file
                    )

                    // Determine MIME type based on file extension
                    val mimeType = when {
                        filePath.endsWith(".pdf", ignoreCase = true) -> "application/pdf"
                        filePath.endsWith(".png", ignoreCase = true) ||
                                filePath.endsWith(".jpg", ignoreCase = true) -> "image/*"

                        else -> "*/*"
                    }

                    val shareIntent = Intent(Intent.ACTION_SEND).apply {
                        putExtra(Intent.EXTRA_STREAM, fileUri)
                        putExtra(
                            "jid",
                            "$phoneNumber@s.whatsapp.net"
                        ) // WhatsApp JID for unsaved numbers
                        putExtra(Intent.EXTRA_TEXT, text)
                        type = mimeType
                        setPackage("com.whatsapp") // Directly opens WhatsApp
                        addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
                    }

                    activity!!.startActivity(shareIntent)

                    result.success("Shared successfully")
                } catch (e: Exception) {
                    result.error("ERROR", "Failed to share: ${e.message}", null)
                }
            } else {
                result.error("INVALID_ARGUMENTS", "Invalid arguments provided", null)
            }
        } else if (call.method == "openThirdPartyApp") {
            val packageName = call.argument<String>("packageName")
            val params = call.argument<Map<String, String>>("params")

            if (packageName != null) {
                val pm = activity?.packageManager
                val launchIntent = pm?.getLaunchIntentForPackage(packageName)
                if (launchIntent != null) {
                    params?.forEach { (key, value) ->
                        launchIntent.putExtra(key, value)
                    }
                    activity?.startActivity(launchIntent)
                    result.success("App launched successfully")
                } else {
                    result.error("APP_NOT_FOUND", "App is not installed", null)
                }
            } else {
                result.error("INVALID_ARGUMENTS", "packageName is required", null)
            }
        } else if (call.method == "setSpeaker") {
            val enable = call.argument<Boolean>("enable") ?: false
            try {
                val audioManager = context!!.getSystemService(Context.AUDIO_SERVICE) as android.media.AudioManager
                // Put device in communication mode to allow routing changes
                audioManager.mode = android.media.AudioManager.MODE_IN_COMMUNICATION
                // Optional: disable BT SCO if forcing device speaker
                if (enable) {
                    try {
                        audioManager.stopBluetoothSco()
                        audioManager.isBluetoothScoOn = false
                    } catch (e: Exception) {
                        // ignore
                    }
                }
                audioManager.isSpeakerphoneOn = enable
                result.success(null)
            } catch (e: Exception) {
                result.error("AUDIO_ROUTE_ERROR", e.message, null)
            }
        } else if (call.method == "getAvailableStorage") {
            try {
                val availableStorageInBytes = getAvailableInternalStorage()
                result.success(availableStorageInBytes)
            } catch (e: Exception) {
                Log.e(tag, "Error getting available storage: ${e.message}", e)
                result.error("STORAGE_ERROR", "Failed to get available storage: ${e.message}", null)
            }
        } else if (call.method == "openStorageSettings") {
            try {
                openStorageSettings(result)
            } catch (e: Exception) {
                Log.e(tag, "Error opening storage settings: ${e.message}", e)
                result.error("STORAGE_ERROR", "Failed to open storage settings: ${e.message}", null)
            }
        } else if (call.method.startsWith("binding.")) {
            if (!BindingNativeHandler.handle(call, result, activity, context)) {
                result.notImplemented()
            }
        } else {
            result.notImplemented()
        }
    }

    private fun generatePdf(imagePaths: List<String>, outputPath: String): String? {
        try {
            val pdfDocument = PdfDocument()
            var pageNumber = 1

            for (imagePath in imagePaths) {
                val bitmap = BitmapFactory.decodeFile(imagePath)
                val pageInfo =
                    PdfDocument.PageInfo.Builder(bitmap.width, bitmap.height, pageNumber).create()
                val page = pdfDocument.startPage(pageInfo)
                val canvas = page.canvas
                val paint = Paint()
                paint.isFilterBitmap = true
                canvas.drawBitmap(bitmap, 0f, 0f, paint)
                pdfDocument.finishPage(page)
                pageNumber++
            }

            val file = File(outputPath)
            val fos = FileOutputStream(file)
            pdfDocument.writeTo(fos)
            pdfDocument.close()
            fos.close()

            return file.absolutePath
        } catch (e: IOException) {
            Log.e("PDF_ERROR", "Error generating PDF", e)
            return null
        }
    }


    fun getMimeType(uri: Uri): String? {
        var mimeType: String? = null
        try {
            mimeType = if (ContentResolver.SCHEME_CONTENT.equals(uri.getScheme())) {
                val cr: ContentResolver = context!!.getContentResolver()
                cr.getType(uri)
            } else {
                val fileExtension: String = MimeTypeMap.getFileExtensionFromUrl(
                    uri
                        .toString()
                )
                MimeTypeMap.getSingleton().getMimeTypeFromExtension(
                    fileExtension.lowercase()
                )
            }
        } catch (e: Exception) {
            mimeType = "*/*"
        }
        return mimeType
    }

    private fun downloadFileFromUrl(url: String, fileName: String): Long {
        val downloadManager = context?.getSystemService(Context.DOWNLOAD_SERVICE) as DownloadManager
        val uri = Uri.parse(url)
        val request = DownloadManager.Request(uri)

        request.setTitle("Downloading $fileName")
        request.setDescription("Downloading file from URL...")
        request.setNotificationVisibility(DownloadManager.Request.VISIBILITY_VISIBLE_NOTIFY_COMPLETED)
        request.setDestinationInExternalPublicDir(Environment.DIRECTORY_DOWNLOADS, fileName)

        return downloadManager.enqueue(request)
    }

    private fun downloadFileFromBytes(fileName: String, bytes: ByteArray): Long {
        val resolver = context?.contentResolver

        // Extract MIME type based on file extension
        val fileExtension = fileName.substringAfterLast('.', "").lowercase()
        val mimeType = when (fileExtension) {
            "jpeg", "jpg" -> "image/jpeg"
            "png" -> "image/png"
            "gif" -> "image/gif"
            "mp4" -> "video/mp4"
            else -> "application/octet-stream" // Default MIME type for unknown files
        }

        val contentValues = ContentValues().apply {
            put(MediaStore.MediaColumns.DISPLAY_NAME, fileName)
            put(MediaStore.MediaColumns.MIME_TYPE, mimeType)

            // Save in appropriate directory based on MIME type
            val relativePath = when {
                mimeType.startsWith("image/") -> "Pictures"
                mimeType.startsWith("video/") -> "Movies"
                else -> "Download"
            }
            put(MediaStore.MediaColumns.RELATIVE_PATH, relativePath)
        }

        // Insert into MediaStore and write the file
        val uri = resolver?.insert(
            if (mimeType.startsWith("image/")) {
                MediaStore.Images.Media.EXTERNAL_CONTENT_URI
            } else if (mimeType.startsWith("video/")) {
                MediaStore.Video.Media.EXTERNAL_CONTENT_URI
            } else {
                MediaStore.Downloads.EXTERNAL_CONTENT_URI
            },
            contentValues
        )

        uri?.let {
            resolver?.openOutputStream(it).use { outputStream ->
                if (outputStream != null) {
                    outputStream.write(bytes)
                }
            }
        }
        return 1
    }

    override fun onDetachedFromEngine(@NonNull binding: FlutterPlugin.FlutterPluginBinding) {
        channel.setMethodCallHandler(null)
    }

    override fun onDetachedFromActivity() {
        this.activity = null;
    }

    override fun onReattachedToActivityForConfigChanges(binding: ActivityPluginBinding) {
        this.activity = binding.activity;
    }

    override fun onAttachedToActivity(binding: ActivityPluginBinding) {
        this.activity = binding.activity
    }

    override fun onDetachedFromActivityForConfigChanges() {
        this.activity = null;
    }

    fun notifyNotificationHandler(data: Map<String, Any?>) {
        if (channel != null) {
            val handler = Handler()
            val runnable = object : Runnable {
                override fun run() {
//                    Log.e(
//                        "MOENGAGE2",
//                        "Native -> Invoking the method channel for click handler"
//                    )
                    channel.invokeMethod(
                        "pushNotificationClickHandler",
                        JSONObject(data).toString()
                    )
                }
            }
            handler.postDelayed(runnable, 0)
        } else {
//            Log.e(
//                "MOENGAGE2",
//                "Native -> Channel is NULL"
//            )
        }
    }

    fun bundleToMap(extras: Bundle): Map<String, Any?> {
        var map = HashMap<String, Any?>()
        val ks: Set<String> = extras.keySet()
        val iterator = ks.iterator()
        while (iterator.hasNext()) {
            val key = iterator.next()
            map.put(key, extras.get(key))
        } //w  w  w.  j a  v  a  2s. co m
        return map
    }

    fun isPackageInstalled(context: Context, packagename: String?): Boolean {
        var result = false
        try {
            context.packageManager.getPackageInfo(packagename!!, PackageManager.GET_ACTIVITIES)
            result = true
        } catch (e: PackageManager.NameNotFoundException) {
            result = false
        }
        return result
    }

    /**
     * Gets the available internal storage space in bytes.
     * 
     * This method calculates the available storage space on the device's internal storage
     * by using the StatFs class to query the filesystem statistics.
     * 
     * @return The available storage space in bytes as a Long value
     * @throws SecurityException if the app doesn't have permission to access storage stats
     * @throws IllegalArgumentException if the path is invalid
     */
    private fun getAvailableInternalStorage(): Long {
        return try {
            val path = Environment.getDataDirectory()
            val stat = StatFs(path.path)
            val availableBytes: Long = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.JELLY_BEAN_MR2) {
                stat.availableBlocksLong * stat.blockSizeLong
            } else {
                @Suppress("DEPRECATION")
                stat.availableBlocks.toLong() * stat.blockSize.toLong()
            }
            Log.d(tag, "Available internal storage: $availableBytes bytes (${availableBytes / (1024 * 1024 * 1024)} GB)")
            availableBytes
        } catch (e: Exception) {
            Log.e(tag, "Error calculating available storage: ${e.message}", e)
            throw e
        }
    }

    /**
     * Opens the device storage settings page.
     * On Android, opens internal storage settings. Falls back to app settings if storage intent is unavailable.
     */
    private fun openStorageSettings(result: Result) {
        val activity = activity
        if (activity == null) {
            result.error("NO_ACTIVITY", "No activity available to launch settings", null)
            return
        }

        try {
            val storageIntent = Intent(Settings.ACTION_INTERNAL_STORAGE_SETTINGS).apply {
                addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            }
            val resolveInfo = context?.packageManager?.resolveActivity(storageIntent, PackageManager.MATCH_DEFAULT_ONLY)

            if (resolveInfo != null) {
                activity.startActivity(storageIntent)
                result.success(true)
            } else {
                // Fallback to app settings if internal storage settings are not available on this device
                val appSettingsIntent = Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS).apply {
                    data = Uri.fromParts("package", activity.packageName, null)
                    addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                }
                activity.startActivity(appSettingsIntent)
                result.success(true)
            }
        } catch (e: Exception) {
            try {
                // Final fallback: open general app settings
                val appSettingsIntent = Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS).apply {
                    data = Uri.fromParts("package", activity.packageName, null)
                    addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                }
                activity.startActivity(appSettingsIntent)
                result.success(true)
            } catch (fallbackException: Exception) {
                Log.e(tag, "Fallback to app settings also failed: ${fallbackException.message}")
                result.error("STORAGE_ERROR", "Failed to open storage settings: ${e.message}", null)
            }
        }
    }
}
