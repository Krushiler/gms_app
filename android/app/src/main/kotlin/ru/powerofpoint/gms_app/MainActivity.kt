package ru.powerofpoint.gms_app

import android.app.StatusBarManager
import android.content.ComponentName
import android.content.Intent
import android.graphics.drawable.Icon
import android.net.Uri
import android.os.Build
import android.os.PowerManager
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import ru.powerofpoint.gms_app.location.LocationSyncForegroundService
import ru.powerofpoint.gms_app.location.LocationSyncPreferences
import ru.powerofpoint.gms_app.location.LocationSyncTileService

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
                        LocationSyncPreferences(applicationContext).saveAndEnable(token, baseUrl)
                        LocationSyncForegroundService.start(applicationContext)
                        result.success(null)
                    }
                    "cancelLocationWorker" -> {
                        LocationSyncForegroundService.stop(applicationContext)
                        result.success(null)
                    }
                    "isBatteryOptimizationEnabled" -> {
                        result.success(isBatteryOptimizationEnabled())
                    }
                    "openBatteryOptimizationSettings" -> {
                        openBatteryOptimizationSettings()
                        result.success(null)
                    }
                    "requestAddLocationTile" -> {
                        requestAddLocationTile(result)
                    }
                    else -> result.notImplemented()
                }
            }
    }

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

    private fun requestAddLocationTile(result: MethodChannel.Result) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.TIRAMISU) {
            result.success(false)
            return
        }

        val prefs = LocationSyncPreferences(this)
        if (prefs.hasRequestedAddTile) {
            result.success(false)
            return
        }

        val statusBarManager = getSystemService(StatusBarManager::class.java)
        if (statusBarManager == null) {
            result.success(false)
            return
        }

        prefs.hasRequestedAddTile = true
        statusBarManager.requestAddTileService(
            ComponentName(this, LocationSyncTileService::class.java),
            getString(R.string.location_sync_tile_label),
            Icon.createWithResource(this, R.drawable.ic_location_sync_tile),
            mainExecutor,
        ) { code ->
            val added = code == StatusBarManager.TILE_ADD_REQUEST_RESULT_TILE_ADDED ||
                code == StatusBarManager.TILE_ADD_REQUEST_RESULT_TILE_ALREADY_ADDED
            result.success(added)
        }
    }
}
