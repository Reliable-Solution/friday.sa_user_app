# Dhamen SDK Proguard Rules
-keep class sa.elm.dhamen.** { *; }
-keep interface sa.elm.dhamen.** { *; }
-dontwarn sa.elm.dhamen.**

# Oppwa HyperPay SDK
-keep class com.oppwa.mobile.** { *; }
-keep interface com.oppwa.mobile.** { *; }
-dontwarn com.oppwa.mobile.**

# IPWorks 3DS SDK
-keep class ipworks3ds.** { *; }
-keep class com.nsoftware.ipworks3ds.** { *; }
-dontwarn ipworks3ds.**
-dontwarn com.nsoftware.ipworks3ds.**

# Coil Image Loader
-keep class coil.** { *; }
-dontwarn coil.**

# Ktor & Kotlinx Serialization
-keep class io.ktor.** { *; }
-keep class kotlinx.serialization.** { *; }
-dontwarn io.ktor.**
-dontwarn kotlinx.serialization.**

# Chucker
-dontwarn com.chuckerteam.chucker.**
