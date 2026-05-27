allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)

    // Force all Flutter plugin subprojects to compile against the same SDK
    // as the app module. Required while Flutter's default compileSdk (34)
    // lags behind transitive plugin requirements
    // (flutter_plugin_android_lifecycle now mandates 36+).
    // Registered here (before the evaluationDependsOn block below) so the
    // afterEvaluate hook lands before plugin projects are evaluated.
    afterEvaluate {
        extensions.findByName("android")?.let { ext ->
            try {
                val setCompileSdk = ext.javaClass.getMethod(
                    "setCompileSdkVersion",
                    Int::class.javaPrimitiveType,
                )
                setCompileSdk.invoke(ext, 36)
            } catch (_: NoSuchMethodException) {
                // Non-Android subproject; ignore.
            }
        }
    }
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
