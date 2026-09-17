package ru.powerofpoint.gms_app.location

import android.app.PendingIntent
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.service.quicksettings.Tile
import android.service.quicksettings.TileService
import androidx.core.service.quicksettings.PendingIntentActivityWrapper
import androidx.core.service.quicksettings.TileServiceCompat
import ru.powerofpoint.gms_app.MainActivity
import ru.powerofpoint.gms_app.R

class LocationSyncTileService : TileService() {
    override fun onStartListening() {
        super.onStartListening()
        updateTileState()
    }

    override fun onClick() {
        super.onClick()

        val prefs = LocationSyncPreferences(this)
        if (prefs.isEnabled) {
            LocationSyncForegroundService.stop(this)
            updateTileState()
            return
        }

        if (!prefs.hasCredentials()) {
            unlockAndRun { openApp() }
            return
        }

        prefs.isEnabled = true
        LocationSyncForegroundService.start(this)
        updateTileState()
    }

    private fun openApp() {
        val intent = Intent(this, MainActivity::class.java).apply {
            flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP
        }
        TileServiceCompat.startActivityAndCollapse(
            this,
            PendingIntentActivityWrapper(
                this,
                0,
                intent,
                PendingIntent.FLAG_UPDATE_CURRENT,
                false,
            ),
        )
    }

    private fun updateTileState() {
        val tile = qsTile ?: return
        val enabled = LocationSyncPreferences(this).isEnabled
        tile.state = if (enabled) Tile.STATE_ACTIVE else Tile.STATE_INACTIVE
        tile.label = getString(R.string.location_sync_tile_label)
        tile.updateTile()
    }

    companion object {
        fun requestUpdate(context: Context) {
            val component = ComponentName(context, LocationSyncTileService::class.java)
            requestListeningState(context, component)
        }
    }
}
