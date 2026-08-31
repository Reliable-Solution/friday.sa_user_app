Pod::Spec.new do |s|
  s.name             = 'DhamenSDK'
  s.version          = '1.1.1'
  s.summary          = 'Dhamen SDK for iOS'
  s.homepage         = 'https://elm.sa'
  s.author           = { 'ELM' => 'info@elm.sa' }
  s.source           = { :path => '.' }
  s.platform         = :ios, '14.0'
  s.vendored_frameworks = 'DhamenSDK.xcframework', 'OPPWAMobile.xcframework', 'ipworks3ds_sdk.xcframework'
end
