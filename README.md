# Sharpsell iOS SDK

## SDK Integrations

Add Sharpsell with Swift Package Manager only. Do not use CocoaPods and do not Embed & Sign
`App.xcframework` or `Flutter.xcframework`.

**Get the SDK via git.** In Xcode: File → Add Package Dependencies → paste this repo URL (not Add
Local, not a sibling folder). Case A publishes `SwiftPackages/` on the branch/tag you select.

```
https://github.com/enparadigm/SharpsellCore.git
```

1. Add the **SharpsellCore** product to your app target.
2. `import SharpsellCore` and call `Sharpsell.services`.
3. Keep Flutter `prebuild` / `assemble` (they read `SwiftPackages` from Xcode’s package checkout).

Do **not** also add `FlutterNativeIntegration`. This package already path-depends on it. Adding both
fails Xcode archive with a duplicate `FlutterFramework` identity.

### 1. Add SharpsellCore

1. File → Add Package Dependencies → `https://github.com/enparadigm/SharpsellCore.git`.
2. Pick the branch/tag your Sharpsell contact gives you (must include `SwiftPackages/`).
3. Add the **SharpsellCore** product. Do not Add Local. Do not add FNI. Do not compile `Sources/`
   into the app.

### 2. Flutter build settings

`SwiftPackages/FlutterNativeIntegration` (engine, plugins, Dart app) and `SwiftPackages/Scripts`
are published on this git repo by Case A. GitHub’s 100MB limit means **dSYMs** and Debug
**kernel_blob.bin** are not in git. Release archives from the package work. Debug / Simulator
need those files from a Case A artifact or a local `flutter build swift-package`, not from clone
alone.

1. Target → Build Settings:
   - `FLUTTER_SWIFT_PACKAGE_OUTPUT` fallback (sample locates the git checkout automatically):
     `$(BUILD_DIR)/../../SourcePackages/checkouts/SharpsellCore/SwiftPackages`
   - `ENABLE_USER_SCRIPT_SANDBOXING` = `NO`
   - Do **not** set `FLUTTER_APPLICATION_PATH` unless every Mac has Flutter installed.
2. Product → Scheme → Edit Scheme → Build → Pre-actions → New Run Script Action (Provide build
   settings from your app target):

```
/bin/sh "$FLUTTER_SWIFT_PACKAGE_OUTPUT/Scripts/flutter_integration.sh" prebuild
```

3. Target → Build Phases → New Run Script Phase (uncheck Based on dependency analysis). Script:

```
/bin/sh "$FLUTTER_SWIFT_PACKAGE_OUTPUT/Scripts/flutter_integration.sh" assemble
```

Input File Lists:

```
$(FLUTTER_SWIFT_PACKAGE_OUTPUT)/Scripts/FlutterAssembleInputs.xcfilelist
```

Debug vs Release is taken from the Xcode configuration (`CONFIGURATION` / `FLUTTER_BUILD_MODE`). You
do not swap framework folders.

## Testing sharpsell in iOS Simulators

Run the **Debug** configuration. The assemble script copies Debug Flutter artifacts. Use **Release**
for App Store / TestFlight archives.

## SDK functions

**Note:** Add the **SharpsellCore** package product, then `import SharpsellCore` and use
`Sharpsell.services`.

Make sure to call `createSmartSellEngine` and then `initialize` before calling any other SDK
functions.

### 1. createSmartSellEngine

This function used to initialise the object required by the SDK - So we its better to call this
function on app start preferably in `didFinishLaunchingWithOptions` function in `AppDelegate` class.

```Swift
 Sharpsell.services.createFlutterEngine()
```

### 2. Initializing the SDK

The SDK has to be initialized before calling any other methods of the SDK. On calling
the `Sharpsell.initialize` method, a success or failure status will be returned via a callback.
Sample code on how to initialize the SDK is given below.

```Swift
/* Initialize Sharpsell
 *
 * coreSdk -
 * country_code, user_meta, name, mobile_number, email is nullable
 * Rest of the fields are required when the app is run as a SDK
 * */
       // Note - If you don't have any of the below data then don't pass null, just pass empty strings
        let initSharpsellData: [String:Any] = [
            "company_code": "sample_sdk", // Company code given to you by sharpsell team
            "user_unique_id": "88888888888", // Mobile number of the user which you want to login into sharpsell
            "user_group_id": "1", // User Group ID given to you by sharpsell team
            "country_code": "",
            "user_meta": "", // If you have user meta, pass those as a string
            "name": "Surya", // User Name
            "mobile_number": "888888888", // User mobile number
            "email": "surya@sharpsell.ai"] // User Email Id
        
        Sharpsell.services.initialize(smartsellParameters: initSharpsellData) {
            //Flutter initialized succecfully
        } onFailure: { (errorMessage, smartsellError) in
            switch smartsellError {
            case .flutterError:
                debugPrint("Error Message: \(errorMessage)")
            case .flutterMethodNotImplemented:
                debugPrint("Error Message: Flutter Method Not Implemented")
            default:
                debugPrint("Error Message: UnKnown Error in \(#function)")
            }
        }
```

## Entry points in the SDK

#### Home Screen

```Swift
       Sharpsell.services.open(arguments: [:]){ (flutterViewController) in
            self.navigationController?.pushViewController(flutterViewController, animated: true)
        } onFailure: { (errorMessage, smartSellError) in
            switch smartSellError {
            case .flutterError:
                debugPrint("Error Message: \(errorMessage)")
            case .flutterMethodNotImplemented:
                debugPrint("")
            default:
                debugPrint("")
            }
        }
```

#### Presentation Screen

```Swift
     let presentationArgs = ["route" : "productPresentationInput",
                                "presentation_name" : presentationInputName,
                                "input_one" : presentationInputOne,
                                "input_two" : presentationInputTwo]
                                
       Sharpsell.services.open(arguments: presentationArgs){ (flutterViewController) in
            self.navigationController?.pushViewController(flutterViewController, animated: true)
        } onFailure: { (errorMessage, smartSellError) in
            switch smartSellError {
            case .flutterError:
                debugPrint("Error Message: \(errorMessage)")
            case .flutterMethodNotImplemented:
                debugPrint("")
            default:
                debugPrint("")
            }
        }
```

#### Launchpad Screen

```Swift
     let launchpadArgs = ["route" : "launchpad"]
                                
       Sharpsell.services.open(arguments: launchpadArgs){ (flutterViewController) in
            self.navigationController?.pushViewController(flutterViewController, animated: true)
        } onFailure: { (errorMessage, smartSellError) in
            switch smartSellError {
            case .flutterError:
                debugPrint("Error Message: \(errorMessage)")
            case .flutterMethodNotImplemented:
                debugPrint("")
            default:
                debugPrint("")
            }
        }
```

#### Marketing Collateral Screen

```Swift
     let mcDirArgs = ["route" : "mcDirectory"]
                                
       Sharpsell.services.open(arguments: mcDirArgs){ (flutterViewController) in
            self.navigationController?.pushViewController(flutterViewController, animated: true)
        } onFailure: { (errorMessage, smartSellError) in
            switch smartSellError {
            case .flutterError:
                debugPrint("Error Message: \(errorMessage)")
            case .flutterMethodNotImplemented:
                debugPrint("")
            default:
                debugPrint("")
            }
        }
```

#### Poster of the day Screen

```Swift
     let potdArgs = ["route" : "potd"]
                                
       Sharpsell.services.open(arguments: potdArgs){ (flutterViewController) in
            self.navigationController?.pushViewController(flutterViewController, animated: true)
        } onFailure: { (errorMessage, smartSellError) in
            switch smartSellError {
            case .flutterError:
                debugPrint("Error Message: \(errorMessage)")
            case .flutterMethodNotImplemented:
                debugPrint("")
            default:
                debugPrint("")
            }
       
```

#### Digital Visiting Card Screen

```Swift
     let dvcArgs = ["route" : "dvc"]
                                
       Sharpsell.services.open(arguments: dvcArgs){ (flutterViewController) in
            self.navigationController?.pushViewController(flutterViewController, animated: true)
        } onFailure: { (errorMessage, smartSellError) in
            switch smartSellError {
            case .flutterError:
                debugPrint("Error Message: \(errorMessage)")
            case .flutterMethodNotImplemented:
                debugPrint("")
            default:
                debugPrint("")
            }
       
```

#### Timer Challenge Home Screen

```Swift
     let tcHomeArgs = ["route" : "tcHome"]
                                
       Sharpsell.services.open(arguments: tcHomeArgs){ (flutterViewController) in
            self.navigationController?.pushViewController(flutterViewController, animated: true)
        } onFailure: { (errorMessage, smartSellError) in
            switch smartSellError {
            case .flutterError:
                debugPrint("Error Message: \(errorMessage)")
            case .flutterMethodNotImplemented:
                debugPrint("")
            default:
                debugPrint("")
            }
 ```    

#### Product Bundle Screen

```Swift
     let productBundleArgs = ["route" : "productBundle"]
                                
       Sharpsell.services.open(arguments: productBundleArgs){ (flutterViewController) in
            self.navigationController?.pushViewController(flutterViewController, animated: true)
        } onFailure: { (errorMessage, smartSellError) in
            switch smartSellError {
            case .flutterError:
                debugPrint("Error Message: \(errorMessage)")
            case .flutterMethodNotImplemented:
                debugPrint("")
            default:
                debugPrint("")
            }
 ```  

#### Quick Links Screen

```Swift
     let quickLinksArgs = ["route" : "quickLinks"]
                                
       Sharpsell.services.open(arguments: quickLinksArgs){ (flutterViewController) in
            self.navigationController?.pushViewController(flutterViewController, animated: true)
        } onFailure: { (errorMessage, smartSellError) in
            switch smartSellError {
            case .flutterError:
                debugPrint("Error Message: \(errorMessage)")
            case .flutterMethodNotImplemented:
                debugPrint("")
            default:
                debugPrint("")
            }
 ```

#### Logout and clear user data

Make sure the `Sharpsell.services.clearData` is called when the user is logging out of the
application.

```Swift
      Sharpsell.services.clearData {
                //Handle logut success
            } onFailure: { message, errorType in
                //Logut Failed
            }
```
