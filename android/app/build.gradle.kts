plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.todo_taks"
    compileSdk = flutter.compileSdkVersion

    // FIX: NDK version
    ndkVersion = "27.0.12077973"

    // IMPORTANT FIX FOR flutter_local_notifications
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_1_8
        targetCompatibility = JavaVersion.VERSION_1_8
        isCoreLibraryDesugaringEnabled = true // <-- REQUIRED
    }

    kotlinOptions {
        jvmTarget = "1.8" // <-- REQUIRED for notifications
    }

    defaultConfig {
        applicationId = "com.example.todo_taks"
        minSdk = 21 // REQUIRED for notifications + image picker
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    // REQUIRED for flutter_local_notifications
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.0.4")

    // Flutter automatically injects dependencies, no need to duplicate them.
}
