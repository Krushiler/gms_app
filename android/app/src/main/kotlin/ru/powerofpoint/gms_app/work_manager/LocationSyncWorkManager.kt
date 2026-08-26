package ru.powerofpoint.gms_app.work_manager

import android.Manifest
import android.annotation.SuppressLint
import android.content.Context
import android.content.pm.PackageManager
import android.location.Location
import android.location.LocationManager
import android.os.Build
import android.os.Looper
import androidx.core.content.ContextCompat
import androidx.work.Constraints
import androidx.work.CoroutineWorker
import androidx.work.ExistingPeriodicWorkPolicy
import androidx.work.NetworkType
import androidx.work.PeriodicWorkRequestBuilder
import androidx.work.WorkManager
import androidx.work.WorkerParameters
import androidx.work.workDataOf
import kotlinx.coroutines.suspendCancellableCoroutine
import kotlinx.coroutines.withTimeoutOrNull
import org.json.JSONObject
import java.net.HttpURLConnection
import java.net.URL
import java.util.concurrent.TimeUnit
import java.util.concurrent.atomic.AtomicBoolean
import kotlin.coroutines.resume

class LocationSyncWorkManager(
    context: Context,
    params: WorkerParameters,
) : CoroutineWorker(context, params) {

    override suspend fun doWork(): Result {
        val token = inputData.getString(KEY_TOKEN)?.takeIf { it.isNotBlank() }
            ?: return Result.failure()
        val baseUrl = inputData.getString(KEY_BASE_URL)?.trimEnd('/')?.takeIf { it.isNotBlank() }
            ?: return Result.failure()

        if (!hasLocationPermission()) {
            return Result.retry()
        }

        val location = withTimeoutOrNull(LOCATION_TIMEOUT_MS) {
            getCurrentLocation()
        } ?: return Result.retry()

        return try {
            postLocation(baseUrl, token, location)
        } catch (_: Exception) {
            Result.retry()
        }
    }

    private fun hasLocationPermission(): Boolean {
        val fine = ContextCompat.checkSelfPermission(
            applicationContext,
            Manifest.permission.ACCESS_FINE_LOCATION,
        ) == PackageManager.PERMISSION_GRANTED
        val coarse = ContextCompat.checkSelfPermission(
            applicationContext,
            Manifest.permission.ACCESS_COARSE_LOCATION,
        ) == PackageManager.PERMISSION_GRANTED
        return fine || coarse
    }

    @SuppressLint("MissingPermission")
    private suspend fun getCurrentLocation(): Location? {
        val locationManager =
            applicationContext.getSystemService(Context.LOCATION_SERVICE) as LocationManager

        val provider = when {
            locationManager.isProviderEnabled(LocationManager.GPS_PROVIDER) ->
                LocationManager.GPS_PROVIDER
            locationManager.isProviderEnabled(LocationManager.NETWORK_PROVIDER) ->
                LocationManager.NETWORK_PROVIDER
            else -> null
        }

        if (provider == null) {
            return locationManager.getLastKnownLocation(LocationManager.GPS_PROVIDER)
                ?: locationManager.getLastKnownLocation(LocationManager.NETWORK_PROVIDER)
        }

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            return suspendCancellableCoroutine { cont ->
                locationManager.getCurrentLocation(
                    provider,
                    null,
                    applicationContext.mainExecutor,
                ) { location ->
                    if (cont.isActive) {
                        cont.resume(
                            location
                                ?: locationManager.getLastKnownLocation(provider),
                        )
                    }
                }
            }
        }

        return suspendCancellableCoroutine { cont ->
            val resumed = AtomicBoolean(false)
            val listener = object : android.location.LocationListener {
                override fun onLocationChanged(location: Location) {
                    if (resumed.compareAndSet(false, true)) {
                        locationManager.removeUpdates(this)
                        if (cont.isActive) cont.resume(location)
                    }
                }

                override fun onProviderEnabled(provider: String) = Unit

                override fun onProviderDisabled(provider: String) {
                    if (resumed.compareAndSet(false, true)) {
                        locationManager.removeUpdates(this)
                        if (cont.isActive) {
                            cont.resume(locationManager.getLastKnownLocation(provider))
                        }
                    }
                }
            }

            cont.invokeOnCancellation {
                locationManager.removeUpdates(listener)
            }

            try {
                locationManager.requestLocationUpdates(
                    provider,
                    0L,
                    0f,
                    listener,
                    Looper.getMainLooper(),
                )
            } catch (_: Exception) {
                if (resumed.compareAndSet(false, true) && cont.isActive) {
                    cont.resume(locationManager.getLastKnownLocation(provider))
                }
            }
        }
    }

    private fun postLocation(baseUrl: String, token: String, location: Location): Result {
        val url = URL("$baseUrl/users/location")
        val connection = (url.openConnection() as HttpURLConnection).apply {
            requestMethod = "POST"
            connectTimeout = 15_000
            readTimeout = 15_000
            doOutput = true
            setRequestProperty("Content-Type", "application/json; charset=utf-8")
            setRequestProperty("Accept", "application/json")
            setRequestProperty("Authorization", "Bearer $token")
        }

        return try {
            val body = JSONObject()
                .put("latitude", location.latitude)
                .put("longitude", location.longitude)
                .toString()

            connection.outputStream.use { output ->
                output.write(body.toByteArray(Charsets.UTF_8))
            }

            when (connection.responseCode) {
                in 200..299 -> Result.success()
                401, 403 -> Result.failure()
                else -> Result.retry()
            }
        } finally {
            connection.disconnect()
        }
    }

    companion object {
        private const val LOCATION_TIMEOUT_MS = 30_000L

        const val UNIQUE_WORK_NAME = "location_sync_periodic"
        const val KEY_TOKEN = "token"
        const val KEY_BASE_URL = "base_url"

        fun enqueue(context: Context, token: String, baseUrl: String) {
            val constraints = Constraints.Builder()
                .setRequiredNetworkType(NetworkType.CONNECTED)
                .build()

            val request = PeriodicWorkRequestBuilder<LocationSyncWorkManager>(
                15,
                TimeUnit.MINUTES,
            )
                .setConstraints(constraints)
                .setInputData(
                    workDataOf(
                        KEY_TOKEN to token,
                        KEY_BASE_URL to baseUrl,
                    ),
                )
                .build()

            WorkManager.getInstance(context).enqueueUniquePeriodicWork(
                UNIQUE_WORK_NAME,
                ExistingPeriodicWorkPolicy.UPDATE,
                request,
            )
        }

        fun cancel(context: Context) {
            WorkManager.getInstance(context).cancelUniqueWork(UNIQUE_WORK_NAME)
        }
    }
}
