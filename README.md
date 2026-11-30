# Sharpsell iOS SDK

## SDK Integrations

Add Sharpsell with Swift Package Manager only. Do not use CocoaPods and do not Embed & Sign
individual Flutter xcframeworks — they ship as binary targets inside this package.

### 1. Add SharpsellCore

1. Unzip / clone this SharpsellCore bundle from the Sharpsell team.
2. In Xcode, File → Add Package Dependencies → Add Local → select this folder
   (the directory that contains `Package.swift`).
3. Add the **SharpsellCore** product to your app target.

`import SharpsellCore` and use `Sharpsell.services`. Engine, Dart app, and plugins are
`Frameworks/Release/*.xcframework` (filled by generate-sdk). Do not add FlutterNativeIntegration,
and do not set `FLUTTER_SWIFT_PACKAGE_OUTPUT` or Flutter assemble scripts.

Do not add a second Firebase iOS SDK Swift package if the plugin xcframeworks already include it.

## Testing sharpsell in iOS Simulators

The shipped xcframeworks are **Release**. You can run the host app in Xcode Debug; Flutter inside
the SDK is still the Release engine. Use **Release** for App Store / TestFlight archives.

## SDK functions

**Note:** `import SharpsellCore` in the class or struct where you access Sharpsell.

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
