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
}

// Certains plugins Flutter anciens (ex. flutter_app_badger) ne déclarent pas de
// « namespace », obligatoire depuis AGP 8. On lui attribue le « group » du plugin.
subprojects {
    afterEvaluate {
        val android = extensions.findByName("android") ?: return@afterEvaluate
        val namespace = android.withGroovyBuilder { getProperty("namespace") } as String?
        if (namespace.isNullOrEmpty()) {
            android.withGroovyBuilder { setProperty("namespace", project.group.toString()) }
        }
    }
}

subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
