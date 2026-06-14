import com.android.build.gradle.AppExtension

val android = project.extensions.getByType(AppExtension::class.java)

android.apply {
    flavorDimensions("flavor-type")

    productFlavors {
        create("prod") {
            dimension = "flavor-type"
            applicationId = "com.mfunctions.driver.prod"
            resValue(type = "string", name = "app_name", value = "DriverPlus")
        }
        create("dev") {
            dimension = "flavor-type"
            applicationId = "com.mfunctions.driver.dev"
            resValue(type = "string", name = "app_name", value = "DriverPlus Dev")
        }
        create("uat") {
            dimension = "flavor-type"
            applicationId = "com.mfunctions.driver.uat"
            resValue(type = "string", name = "app_name", value = "DriverPlus Uat")
        }
        create("sit") {
            dimension = "flavor-type"
            applicationId = "com.mfunctions.driver.sit"
            resValue(type = "string", name = "app_name", value = "DriverPlus Sit")
        }
    }
}