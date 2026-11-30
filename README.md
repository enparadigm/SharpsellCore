# Sharpsell iOS SDK

## SDK Integrations

Add Sharpsell with Swift Package Manager only. Do not use CocoaPods and do not Embed & Sign
`App.xcframework` or `Flutter.xcframework`.

1. Add **FlutterNativeIntegration** (from SharpsellCore's `SwiftPackages/`) as a local Swift package.
2. Add `SharpsellCore/Sources/SharpsellCore/*.swift` to the app target (`Sharpsell.services`).
3. Set `FLUTTER_SWIFT_PACKAGE_OUTPUT` and run Flutter's `prebuild` / `assemble` scripts.

Xcode cannot nest `FlutterNativeIntegration` under SharpsellCore (duplicate `FlutterFramework`
identity). SharpsellCore's Package.swift is API-only. The host app must add FlutterNativeIntegration
directly.

### 1. Add FlutterNativeIntegration

1. Unzip / clone the SharpsellCore bundle from the Sharpsell team.
2. In Xcode, File → Add Package Dependencies → Add Local → select
   `SharpsellCore/SwiftPackages/FlutterNativeIntegration`.
3. Add the **FlutterNativeIntegration** product to your app target.
4. Add `Sources/SharpsellCore/*.swift` to the app target (same APIs as `Sharpsell.services`).

### 2. FlutterNativeIntegration build settings

Generated `SwiftPackages/FlutterNativeIntegration` (engine, plugins, Dart app) and
`SwiftPackages/Scripts` sit next to SharpsellCore. The host links FNI; it does not nest it.

1. Target → Build Settings:
   - `FLUTTER_SWIFT_PACKAGE_OUTPUT` = path to `SwiftPackages` (sibling checkout:
     `$(SRCROOT)/../SharpsellCore/SwiftPackages`)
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

**Note:** Host apps compile `Sources/SharpsellCore/*.swift` into the app target, so there is no
`import SharpsellCore`. Use `Sharpsell.services` directly. If you instead add SharpsellCore as a
Swift package product (SwiftPM CLI), then `import SharpsellCore`.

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
