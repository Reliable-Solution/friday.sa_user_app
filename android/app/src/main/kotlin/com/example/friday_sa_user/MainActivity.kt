package com.friday.sa.user

import android.os.Bundle
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import sa.elm.dhamen.DhamenLauncher

class MainActivity : FlutterFragmentActivity() {
    private val CHANNEL = "com.friday.sa/dhamen"

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // Register Dhamen SDK as early as possible
        DhamenLauncher.register(this)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        
        val dhamenChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
        fun sendNativeLog(log: String) {
            println(log)
            runOnUiThread {
                dhamenChannel.invokeMethod("onNativeLog", mapOf("log" to log))
            }
        }

        dhamenChannel.setMethodCallHandler { call, result ->
            if (call.method == "launchDhamen") {
                val checkoutId = call.argument<String>("checkoutId")
                sendNativeLog("💠 [NATIVE Android] launchDhamen called with checkoutId: $checkoutId (Production/Live SDK)")
                if (checkoutId != null) {
                    sendNativeLog("💠 [NATIVE Android] Invoking DhamenLauncher.launch...")
                    try {
                        DhamenLauncher.launch(
                            activity = this,
                            checkoutId = checkoutId,
                            primaryColor = "#2D286E",
                            callback = object : DhamenLauncher.Companion.PaymentResultCallback {
                                override fun onSuccess(details: String) {
                                    sendNativeLog("💠 [NATIVE] SDK ON_SUCCESS TRIGGERED: $details")
                                    val map = HashMap<String, Any>()
                                    map["status"] = "success"
                                    map["details"] = details
                                    runOnUiThread { result.success(map) }
                                }
                                override fun onError(errorMessage: String, referenceNumber: String?) {
                                    sendNativeLog("❌ [NATIVE] SDK ON_ERROR TRIGGERED: $errorMessage, ref: $referenceNumber")
                                    val map = HashMap<String, Any>()
                                    map["status"] = "error"
                                    map["message"] = errorMessage
                                    if (referenceNumber != null) {
                                        map["referenceNumber"] = referenceNumber
                                    }
                                    runOnUiThread { result.success(map) }
                                }
                                override fun onCancel() {
                                    sendNativeLog("⚠️ [NATIVE] SDK ON_CANCEL TRIGGERED")
                                    val map = HashMap<String, Any>()
                                    map["status"] = "cancelled"
                                    runOnUiThread { result.success(map) }
                                }
                            }
                        )
                    } catch (e: Exception) {
                        sendNativeLog("❌ [NATIVE] SDK CRITICAL LAUNCH ERROR: ${e.message}")
                        result.error("LAUNCH_ERROR", e.message, null)
                    }
                } else {
                    result.error("INVALID_ARGUMENT", "Checkout ID is missing", null)
                }
            } else {
                result.notImplemented()
            }
        }
    }
}

