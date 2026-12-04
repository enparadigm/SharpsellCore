
Pod::Spec.new do |s|
  s.name             = 'daily_flutter'
  s.version          = '0.41.0'
  s.summary          = 'The Daily Client SDK for Flutter'
  s.description      = <<-DESC
The Daily Client SDK allows you to build video and audio calling into your Flutter applications
DESC
  s.homepage         = 'https://daily.co'
  s.license          = {
    :type => 'proprietary' ,
    :text => 'Copyright Daily.co 2022. All Rights Reserved'
  }
  s.author           = { 'Daily' => 'help@daily.co' }
  s.platform = :ios, '14.0'

  s.dependency 'Flutter'
  s.source = { :path => '.' }
  s.source_files = 'daily_flutter/Sources/daily_flutter/**/*'

  ## Downloaded rather than built: a consumer has no daily-ios checkout. The development podspec
  ## builds the same framework from ../../daily-ios instead. Bump with each daily-ios release;
  ## the plugin and the SDK it wraps are released together.
  s.prepare_command = <<-CMD
    set -e
    if [ ! -d Frameworks/Daily.xcframework ]; then
      mkdir -p Frameworks
      curl -fsSL -o Frameworks/Daily.xcframework.zip \
        https://sdk-downloads.daily.co/daily-client-ios-0.41.0.zip
      (cd Frameworks && unzip -q Daily.xcframework.zip && rm Daily.xcframework.zip)
    fi
  CMD

  ## Vendoring is what makes CocoaPods embed and code-sign it. Daily is a dynamic framework, so
  ## linking alone leaves a dyld error at launch.
  s.vendored_frameworks = 'Frameworks/Daily.xcframework'

  s.pod_target_xcconfig = {
    'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386',
    'DEFINES_MODULE' => 'YES',
  }
end
