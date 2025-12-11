package com.example.lab14

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

class MainActivity: FlutterActivity() {
    private val CHANNEL = "native/time_channel"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                if (call.method == "getCurrentTime") {

                    val formatter = SimpleDateFormat("HH:mm:ss", Locale.getDefault())
                    val currentTime = formatter.format(Date())

                    result.success(currentTime)
                } else {
                    result.notImplemented()
                }
            }
    }
}