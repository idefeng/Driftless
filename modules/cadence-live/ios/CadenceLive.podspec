Pod::Spec.new do |s|
  s.name           = 'CadenceLive'
  s.version        = '1.0.0'
  s.summary        = 'Lock screen and Dynamic Island presentation for Driftless'
  s.description    = 'ActivityKit Live Activity bridge for real-time running cadence display and controls.'
  s.author         = 'idefeng'
  s.homepage       = 'https://docs.expo.dev/modules/'
  s.platforms      = {
    :ios => '16.4'
  }
  s.source         = { git: '' }
  s.static_framework = true

  s.dependency 'ExpoModulesCore'

  # Swift/Objective-C compatibility
  s.pod_target_xcconfig = {
    'DEFINES_MODULE' => 'YES',
  }

  s.source_files = "**/*.{h,m,mm,swift,hpp,cpp}"
end
