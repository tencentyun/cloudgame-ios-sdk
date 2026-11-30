Pod::Spec.new do |spec|
  spec.name         = 'TCRSDK'
  spec.version      = '3.18.1'
  spec.license      = { :type => 'MIT' }
  spec.homepage     = 'https://github.com/tencentyun/cloudgame-ios-sdk'
  spec.summary      = 'Tencent Cloud Gaming Software Development Kit for iOS (static XCFramework).'
  spec.authors      = { 'xxhapecheng' => 'xxhapecheng@tencent.com' }
  spec.source       = { :path => './' }
  # 静态产品线：TCRSDK.xcframework 为静态归档（仅 ios-arm64 真机切片），
  # TWEBRTC 当前仍以动态 Framework 交付，接入方需 Embed & Sign。
  spec.platform     = :ios, '15.0'
  spec.pod_target_xcconfig = {
    'ENABLE_BITCODE' => 'OFF'
  }
  spec.vendored_frameworks = 'SDK/TCRSDK.xcframework', 'SDK/TWEBRTC.framework'
  # 隐私清单作为资源拷入 App 根目录，由 Xcode 聚合进 Privacy Report
  spec.resource = 'PrivacyInfo.xcprivacy'
  spec.info_plist = {
    'UISupportedInterfaceOrientations' => [
      'UIInterfaceOrientationPortrait',
      'UIInterfaceOrientationLandscapeLeft',
      'UIInterfaceOrientationLandscapeRight',
    ],
    'NSMicrophoneUsageDescription' => '云游戏互动时需要开启麦克风',
    'NSCameraUsageDescription' => '云游戏互动时需要开启摄像头'
  }
end
