import UIKit
import React
import React_RCTAppDelegate
import ReactAppDependencyProvider
import Expo
import OrganicExternalScreen
import intercom_react_native

let IntercomAppKey = "<REDACTED>"
let IntercomAppId = "<REDACTED>"

class AppSceneDelegate : UIResponder, UIWindowSceneDelegate {
  var window: UIWindow?
  
  static func getDefaultConfiguration() -> UISceneConfiguration {
    let configuration = UISceneConfiguration(name: "OrganicAppScene", sessionRole: .windowApplication)
    configuration.delegateClass = AppSceneDelegate.self
    return configuration
  }
  
  func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
    guard let windowScene = (scene as? UIWindowScene),
          let appDelegate = (UIApplication.shared.delegate as? AppDelegate) else { return }
    
    let window = UIWindow(windowScene: windowScene)
    window.frame = windowScene.coordinateSpace.bounds
    
    appDelegate.reactNativeFactory?.startReactNative(
      withModuleName: "TestScreenMirroring",
      in: window,
      launchOptions: nil
    )
    
    IntercomModule.initialize(
      IntercomAppKey,
      withAppId: IntercomAppId
    )
    
    self.window = window
  }
}

@main
class AppDelegate: ExpoAppDelegate {
  var window: UIWindow?
  
  var reactNativeDelegate: ReactNativeDelegate?
  var reactNativeFactory: RCTReactNativeFactory?
  
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]? = nil
  ) -> Bool {
    let delegate = ReactNativeDelegate()
    let factory = ExpoReactNativeFactory(delegate: delegate)
    delegate.dependencyProvider = RCTAppDependencyProvider()
    
    reactNativeDelegate = delegate
    reactNativeFactory = factory
    bindReactNativeFactory(factory)
    
    return true
  }
  
  func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
    if #available(iOS 16.0, *) {
      if (connectingSceneSession.role == .windowExternalDisplayNonInteractive) {
        return OrganicExternalScreenScreenSceneDelegate.getConfiguration()
      }
    } else {
      if (connectingSceneSession.role == .windowExternalDisplay) {
        return OrganicExternalScreenScreenSceneDelegate.getConfiguration()
      }
    }
    
    return AppSceneDelegate.getDefaultConfiguration()
  }
}

class ReactNativeDelegate: ExpoReactNativeFactoryDelegate {
  override func sourceURL(for bridge: RCTBridge) -> URL? {
    // needed to return the correct URL for expo-dev-client.
    bridge.bundleURL ?? bundleURL()
  }
  
  override func bundleURL() -> URL? {
#if DEBUG
    RCTBundleURLProvider.sharedSettings().jsBundleURL(forBundleRoot: "index")
#else
    Bundle.main.url(forResource: "main", withExtension: "jsbundle")
#endif
  }
}
