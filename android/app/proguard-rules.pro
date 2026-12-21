# ProGuard / R8 rules for CitiMovers (Flutter Android app).

# Flutter engine and embedding.
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.util.** { *; }
-keep class io.flutter.view.** { *; }
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }

# Preserve annotations and generic signatures used by reflection-based
# libraries (Firebase / Google Play Services).
-keepattributes Signature
-keepattributes *Annotation*

# Flutter may reference Play Core split-install classes that are not
# bundled in normal APK builds.
-dontwarn com.google.android.play.core.splitcompat.SplitCompatApplication
-dontwarn com.google.android.play.core.splitinstall.**
-dontwarn com.google.android.play.core.splitinstall.SplitInstallStateHelper
-dontwarn com.google.android.play.core.tasks.**
