package ru.powerofpoint.gms_app

import android.content.Intent
import android.net.Uri
import android.os.PowerManager
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import ru.powerofpoint.gms_app.work_manager.LocationSyncWorkManager

class MainActivity : FlutterActivity() {
    private val channelName = "ru.powerofpoint.gms_app/platform"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channelName)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "setupLocationWorker" -> {
                        val token = call.argument<String>("token")
                        val baseUrl = call.argument<String>("baseUrl")
                        if (token.isNullOrBlank() || baseUrl.isNullOrBlank()) {
                            result.error(
                                "INVALID_ARGS",
                                "token and baseUrl are required",
                                null,
                            )
                            return@setMethodCallHandler
                        }
                        LocationSyncWorkManager.enqueue(
                            context = applicationContext,
                            token = token,
                            baseUrl = baseUrl,
                        )
                        result.success(null)
                    }
                    "cancelLocationWorker" -> {
                        LocationSyncWorkManager.cancel(applicationContext)
                        result.success(null)
                    }
                    "isBatteryOptimizationEnabled" -> {
                        result.success(isBatteryOptimizationEnabled())
                    }
                    "openBatteryOptimizationSettings" -> {
                        openBatteryOptimizationSettings()
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
    }

    /** True when the system may restrict the app in the background (not exempt). */
    private fun isBatteryOptimizationEnabled(): Boolean {
        val powerManager = getSystemService(POWER_SERVICE) as PowerManager
        return !powerManager.isIgnoringBatteryOptimizations(packageName)
    }

    private fun openBatteryOptimizationSettings() {
        try {
            startActivity(Intent(Settings.ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS))
        } catch (_: Exception) {
            startActivity(
                Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS).apply {
                    data = Uri.fromParts("package", packageName, null)
                },
            )
        }
    }
}
