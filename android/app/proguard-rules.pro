# Keep rules for release (R8). Flutter and most plugins ship their own
# consumer rules; add project-specific ones here when a release crash
# points at a stripped class.

# flutter_local_notifications: scheduled notifications are serialized with Gson.
-keep class com.dexterous.** { *; }
-keep class com.google.gson.** { *; }
-keepattributes Signature
-keepattributes *Annotation*

# Play Core (deferred components) referenced by the Flutter engine.
-dontwarn com.google.android.play.core.**
