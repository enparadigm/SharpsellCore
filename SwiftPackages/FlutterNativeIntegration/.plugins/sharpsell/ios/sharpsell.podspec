#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint sharpsell.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'sharpsell'
  s.version          = '0.0.1'
  s.summary          = 'Sharpsell Plugin'
  s.description      = <<-DESC
Sharpsell Plugin
                       DESC
  s.homepage         = 'http://example.com'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Your Company' => 'email@example.com' }
  s.source           = { :path => '.' }
  s.source_files = 'sharpsell/Sources/sharpsell/**/*.swift'
  s.dependency 'Flutter'
  s.frameworks = 'CoreTelephony', 'MessageUI'
  s.platform = :ios, '15.0'

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS' => 'armv7' }
  s.swift_version = '5.0'
end
