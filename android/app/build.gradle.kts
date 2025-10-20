plugins {
    id("com.android.application")
    // START: FlutterFire Configuration
    id("com.google.gms.google-services")
    // END: FlutterFire Configuration
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.uber_shop_app"
    compileSdk = flutter.compileSdkVersion

    // ✅ Gunakan versi NDK yang sesuai dengan Firebase (bukan bawaan Flutter)
    ndkVersion = "27.0.12077973"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        // ✅ Application ID
        applicationId = "com.example.uber_shop_app"

        // ✅ Tingkatkan minSdk ke 23 (Firebase minimal 23)
        minSdk = 23

        // ✅ Target SDK disarankan 34 untuk Android 14+
        targetSdk = 34

        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            // untuk sementara gunakan debug key agar bisa jalan di mode release
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
