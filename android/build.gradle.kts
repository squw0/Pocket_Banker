// allprojects {
//     repositories {
//         google()
//         mavenCentral()
//     }
// }

// val newBuildDir: Directory =
//     rootProject.layout.buildDirectory
//         .dir("../../build")
//         .get()
// rootProject.layout.buildDirectory.value(newBuildDir)

// subprojects {
//     val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
//     project.layout.buildDirectory.value(newSubprojectBuildDir)
// }
// subprojects {
//     project.evaluationDependsOn(":app")
// }

// tasks.register<Delete>("clean") {
//     delete(rootProject.layout.buildDirectory)
// }
//
// plugins {
//   // Add the dependency for the Google services Gradle plugin
//   id("com.google.gms.google-services") version "4.4.4" apply false
// }

buildscript {
    // Aktualizujemy Kotlin do nowszej wersji
    val kotlin_version by extra("1.9.24") 

    repositories {
        google()
        mavenCentral()
    }

    dependencies {
        // ZMIANA: Aktualizacja AGP do wersji 8.3.1 (kompatybilnej z nowym Gradle)
        classpath("com.android.tools.build:gradle:8.3.1")
        
        // Wtyczka Kotlin
        classpath("org.jetbrains.kotlin:kotlin-gradle-plugin:$kotlin_version")
        
        // Wtyczka Google Services
        classpath("com.google.gms:google-services:4.4.1")
    }
}

// Reszta pliku bez zmian (allprojects, rootProject.layout...)
allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory = rootProject.layout.buildDirectory.dir("../../build").get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}