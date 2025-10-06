//
//  OrganicExternalScreenScreenSceneDelegate.swift
//  TestScreenMirroring
//
//  Created by Aleksei Savelev on 10/6/25.
//

import UIKit
import Foundation

public class OrganicExternalScreenScreenSceneDelegate : NSObject, UIWindowSceneDelegate {
  public var window: UIWindow?
  var windowScene: UIWindowScene?
  
  public static func getConfiguration() -> UISceneConfiguration {
    let sessionRole: UISceneSession.Role
    if #available(iOS 16.0, *) {
      sessionRole = .windowExternalDisplayNonInteractive
    } else {
      sessionRole = .windowExternalDisplay
    }
    let configuration = UISceneConfiguration(name: "OrganicExternalScreenScene", sessionRole: sessionRole)
    configuration.delegateClass = OrganicExternalScreenScreenSceneDelegate.self
    return configuration
  }
  
  public func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
    guard let windowScene = (scene as? UIWindowScene) else { return }
    
    self.windowScene = windowScene
    
    OrganicExternalScreenSceneManager.shared.notifyOnSceneCreated(id: session.persistentIdentifier)
  }
  
  public func sceneDidDisconnect(_ scene: UIScene) {
    OrganicExternalScreenSceneManager.shared.notifyOnSceneRemoved(id: scene.session.persistentIdentifier)
  }
  
  func showIfPossible() {
    guard let windowScene = self.windowScene else { return }
    
    let window = UIWindow(windowScene: windowScene)
    window.rootViewController = UIViewController()
    window.backgroundColor = .red
    
    window.makeKeyAndVisible()
    
    self.window = window
  }
  
  func hideIfPossible() {
    window?.isHidden = true
    window?.windowScene = nil
  }
}
