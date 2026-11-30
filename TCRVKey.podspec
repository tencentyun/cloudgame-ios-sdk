Pod::Spec.new do |spec|
  spec.name         = 'TCRVKey'
  spec.version      = '3.18.1'
  spec.license      = { :type => 'MIT' }
  spec.homepage     = 'https://github.com/tencentyun/cloudgame-ios-sdk'
  spec.summary      = 'Tencent Cloud Gaming Virtual Key for iOS (static XCFramework, optional).'
  spec.authors      = { 'xxhapecheng' => 'xxhapecheng@tencent.com' }
  spec.source       = { :path => './' }
  # 静态产品线可选组件：仅虚拟按键客户集成；静态库不自动携带资源，
  # tcgvkey.bundle 作为资源拷入 App，SDK 内从主 bundle 加载。
  spec.platform     = :ios, '15.0'
  spec.pod_target_xcconfig = {
    'ENABLE_BITCODE' => 'OFF'
  }
  spec.vendored_frameworks = 'SDK/TCRVkey.xcframework'
  spec.resource = 'Resources/tcgvkey.bundle'
  spec.dependency 'TCRSDK'
end
