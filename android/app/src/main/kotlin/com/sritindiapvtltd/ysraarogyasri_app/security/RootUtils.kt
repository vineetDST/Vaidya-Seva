package com.sritindiapvtltd.ysraarogyasri_app.security


import android.content.Context
import android.content.pm.PackageManager
import android.os.Build
import java.io.BufferedReader
import java.io.File
import java.io.InputStreamReader

object RootUtils {

    private val suPaths = arrayOf(
        "/system/bin/su",
        "/system/xbin/su",
        "/sbin/su",
        "/system/su",
        "/system/bin/.ext/su",
        "/system/usr/we-need-root/su"
    )

    private val suspiciousApps = arrayOf(
        "com.noshufou.android.su",
        "com.thirdparty.superuser",
        "eu.chainfire.supersu",
        "com.koushikdutta.superuser",
        "com.kingroot.kinguser",
        "com.supercell.supersu"
    )

    fun isDeviceRooted(context: Context): Boolean {
        return checkBuildTags() ||
                checkSuExist() ||
                checkForBusyBox() ||
                canExecuteSu() ||
                checkSuPackages(context)
    }

    private fun checkBuildTags(): Boolean {
        val buildTags = Build.TAGS
        return buildTags != null && buildTags.contains("test-keys")
    }

    private fun checkSuExist(): Boolean {
        for (path in suPaths) {
            try {
                val f = File(path)
                if (f.exists()) return true
            } catch (_: Exception) { }
        }
        return false
    }

    private fun checkForBusyBox(): Boolean {
        // BusyBox often exists on rooted devices
        try {
            val process = Runtime.getRuntime().exec(arrayOf("/system/xbin/which", "busybox"))
            val br = BufferedReader(InputStreamReader(process.inputStream))
            val line = br.readLine()
            br.close()
            if (!line.isNullOrEmpty()) return true
        } catch (_: Exception) { }
        return false
    }

    private fun canExecuteSu(): Boolean {
        return try {
            val p = Runtime.getRuntime().exec(arrayOf("/system/xbin/su", "-c", "id"))
            val br = BufferedReader(InputStreamReader(p.inputStream))
            val output = br.readLine()
            br.close()
            output != null && output.contains("uid=")
        } catch (_: Exception) {
            false
        }
    }

    private fun checkSuPackages(context: Context): Boolean {
        val pm: PackageManager = context.packageManager
        for (pkg in suspiciousApps) {
            try {
                pm.getPackageInfo(pkg, 0)
                return true
            } catch (_: PackageManager.NameNotFoundException) { }
        }
        return false
    }
}
