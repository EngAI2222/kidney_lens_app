plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.kidney_lens_new"
    compileSdk = flutter.compileSdkVersion
    
    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        // 🌟 تحديث الـ Application ID ليكون فريداً واحترافياً لمشروعك
        applicationId = "com.abukhaled.kidneylens.premium2"
        
        // 🌟 تثبيت الـ minSdk على 21 (شرط إلزامي وحاسم لتشغيل TFLite بدون تعليق)
        minSdk = flutter.minSdkVersion
        
        // 🌟 تثبيت الـ targetSdk على 34 ليتوافق مع متطلبات أندرويد وفلاتر الحديث
        targetSdk = 34
        
        versionCode = 1
        versionName = "1.0"
    }
    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
