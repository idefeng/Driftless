Pod::Spec.new do |s|
  s.name           = 'CadenceAudio'
  s.version        = '1.0.0'
  s.summary        = 'Sample-accurate running cadence audio engine'
  s.description    = 'AVAudioEngine look-ahead metronome with zero cumulative drift and audio coexistence.'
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
