#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint push.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'push'
  s.version          = '3.5.0'
  s.summary          = 'Push notifications in Flutter without firebase_messaging.'
  s.description      = <<-DESC
Push notifications in Flutter without firebase_messaging for Android, iOS and macOS.
                       DESC
  s.homepage         = 'https://github.com/ben-xD/push'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Ben Butterworth' => 'push@orth.uk' }
  s.source           = { :path => '.' }
  # Sources live under push/Sources so the same files can be built by Swift
  # Package Manager via darwin/push/Package.swift. CocoaPods compiles both
  # targets into a single module, so the Swift files see the pigeon types
  # without an import; see the `#if SWIFT_PACKAGE` guards in the Swift sources.
  s.source_files = 'push/Sources/push/**/*.swift',
                   'push/Sources/push_pigeon/**/*.{h,m}'
  # Privacy manifest, as per
  # https://docs.flutter.dev/packages-and-plugins/swift-package-manager/for-plugin-authors
  s.resource_bundles = {'push_privacy' => ['push/Sources/push/PrivacyInfo.xcprivacy']}
  s.public_header_files = 'push/Sources/push_pigeon/include/**/*.h'
  # As per https://docs.flutter.dev/packages-and-plugins/developing-packages#shared-ios-and-macos-implementations
  s.ios.dependency 'Flutter'
  s.osx.dependency 'FlutterMacOS'
  s.ios.deployment_target = '13.0'
  s.osx.deployment_target = '10.15'

  # Flutter.framework does not contain a i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version = '5.0'
end
