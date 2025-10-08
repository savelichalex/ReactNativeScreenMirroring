Pod::Spec.new do |s|
  s.name           = 'OrganicExternalScreen'
  s.version        = '1.0.0'
  s.summary        = 'An a external workout screen sharing library'
  s.description    = 'Connect specified screen to the external device'
  s.author         = 'Aleksei Savelev'
  s.homepage       = 'https://docs.expo.dev/modules/'
  s.platforms      = { :ios => '15.1' }
  s.source         = { git: '' }
  s.static_framework = true

  s.dependency 'Expo'
  s.dependency 'ExpoModulesCore'

  # Swift/Objective-C compatibility
  s.pod_target_xcconfig = {
    'DEFINES_MODULE' => 'YES',
    'SWIFT_COMPILATION_MODE' => 'wholemodule'
  }

  s.source_files = "**/*.{h,m,mm,swift,hpp,cpp}"
end
