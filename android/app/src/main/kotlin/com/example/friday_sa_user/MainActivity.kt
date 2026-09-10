package com.friday.sa.user

import android.os.Bundle
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import sa.elm.dhamen.DhamenLauncher

class MainActivity : FlutterFragmentActivity() {
    private val CHANNEL = "com.scan.sa/dhamen"

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // Register Dhamen SDK as early as possible
        DhamenLauncher.register(this)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            if (call.method == "launchDhamen") {
                val checkoutId = call.argument<String>("checkoutId")
                println("💠 [NATIVE] launchDhamen method hit with checkoutId: $checkoutId")
                if (checkoutId != null) {
                    println("💠 [NATIVE] Invoking DhamenLauncher.launch...")
                    try {
                        DhamenLauncher.launch(
                            activity = this,
                            checkoutId = checkoutId,
                            callback = object : DhamenLauncher.Companion.PaymentResultCallback {
                                override fun onSuccess(details: String) {
                                    println("💠 [NATIVE] SDK ON_SUCCESS TRIGGERED")
                                    val map = HashMap<String, Any>()
                                    map["status"] = "success"
                                    map["details"] = details
                                    runOnUiThread { result.success(map) }
                                }
                                override fun onError(errorMessage: String) {
                                    println("💠 [NATIVE] SDK ON_ERROR TRIGGERED: $errorMessage")
                                    val map = HashMap<String, Any>()
                                    map["status"] = "error"
                                    map["message"] = errorMessage
                                    runOnUiThread { result.success(map) }
                                }
                                override fun onCancel() {
                                    println("💠 [NATIVE] SDK ON_CANCEL TRIGGERED")
                                    val map = HashMap<String, Any>()
                                    map["status"] = "cancelled"
                                    runOnUiThread { result.success(map) }
                                }
                            }
                        )
                    } catch (e: Exception) {
                        println("💠 [NATIVE] SDK CRITICAL LAUNCH ERROR: ${e.message}")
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

