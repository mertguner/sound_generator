#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint sound_generator_advanced.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'sound_generator_advanced'
  s.version          = '1.0.0'
  s.summary          = 'Procedural audio generator plugin for Flutter with smooth frequency transitions and waveform visualization.'
  s.description      = <<-DESC
Sound Generator is a procedural audio plugin for Flutter applications. It enables smooth frequency transitions and allows users to visualize signal waveforms in real-time.
                       DESC
  s.homepage         = 'https://github.com/nafiskabbo/sound_generator_advanced'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Nafis Kabbo' => 'nafiskabbo30@gmail.com' }
  s.source           = { :path => '.' }
  s.source_files = 'sound_generator_advanced/Sources/sound_generator_advanced/**/*'
  s.resource_bundles = {'sound_generator_advanced_privacy' => ['sound_generator_advanced/Sources/sound_generator_advanced/PrivacyInfo.xcprivacy']}
  s.dependency 'Flutter'
  s.platform = :ios, '13.0'

  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version = '5.0'
end
