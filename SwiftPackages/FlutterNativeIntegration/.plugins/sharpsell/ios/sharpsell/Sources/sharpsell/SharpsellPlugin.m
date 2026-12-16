#import "./include/sharpsell/SharpsellPlugin.h"
#if __has_include(<sharpsell/sharpsell-Swift.h>)
#import <sharpsell/sharpsell-Swift.h>
#else
// Support project import fallback if the generated compatibility header
// is not copied when this plugin is created as a library.
// https://forums.swift.org/t/swift-static-libraries-dont-copy-generated-objective-c-header/19816
#import "sharpsell-Swift.h"
#endif

@implementation SharpsellPlugin
+ (void)registerWithRegistrar:(NSObject<FlutterPluginRegistrar>*)registrar {
  [SwiftSharpsellPlugin registerWithRegistrar:registrar];
}
@end
