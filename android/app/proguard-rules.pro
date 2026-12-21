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

# WorkManager (pulled in by Google Mobile Ads / Firebase) stores its jobs in a
# Room database that Room instantiates by reflection (WorkDatabase_Impl).
# Under R8 full mode a bare `-keep class` no longer keeps the no-arg
# constructor, which crashed release builds at startup with
# "Failed to create an instance of androidx.work.impl.WorkDatabase".
-keep class * extends androidx.room.RoomDatabase { <init>(); }
# Keeping only the constructor was not enough on the store build, so keep
# WorkManager and Room whole (small libraries, negligible size cost).
-keep class androidx.work.** { *; }
-keep class androidx.room.** { *; }
-keep class * extends androidx.room.RoomDatabase { *; }
-keep class androidx.sqlite.** { *; }
