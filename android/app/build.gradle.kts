plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.meego.meego"
    compileSdk = flutter.compileSdkVersion
    // NDK r27+ produces 16KB-aligned native libraries (Android 15+ devices use
    // 16KB memory pages; Play Store requires it for new uploads from Nov 2025).
    ndkVersion = "27.0.12077973"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        applicationId = "com.meego.meego"
        minSdk = 24
        targetSdk = 35
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // 16KB page-size compliance: keep .so files uncompressed inside the APK so
    // the loader can mmap them directly with 16KB alignment intact.
    packaging {
        jniLibs {
            useLegacyPackaging = false
        }
    }

    buildTypes {
        release {
            // Signing with the debug keys for now so `flutter run --release`
            // works locally. CodeMagic injects the real keystore at CI time.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
