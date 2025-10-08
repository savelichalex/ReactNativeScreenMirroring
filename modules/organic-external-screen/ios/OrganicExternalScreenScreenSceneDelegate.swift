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
    
    var bgColor: UIColor = .black {
        didSet {
            window?.backgroundColor = bgColor
            viewController?.view?.backgroundColor = bgColor
        }
    }
    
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
        hideIfPossible()
        
        OrganicExternalScreenSceneManager.shared.notifyOnSceneRemoved(id: scene.session.persistentIdentifier)
    }
    
    private var viewController: UIViewController?
    private var surface: SurfaceCompat?
    
    func showIfPossible(_ appName: String) {
        guard let windowScene = self.windowScene else { return }
        
        let surface = SurfaceCompat(
            appName: appName,
            windowScene: windowScene
        )
        
        do {
            let view = try surface.view()
            let viewController: UIViewController = .init()
            viewController.view = view
            viewController.view.backgroundColor = bgColor
            
            let window = UIWindow(windowScene: windowScene)
            window.rootViewController = viewController
            window.backgroundColor = bgColor
            
            surface.start()
            
            window.makeKeyAndVisible()
            
            self.surface = surface
            self.window = window
            self.viewController = viewController
        } catch {
            // no-op
        }
    }
    
    func hideIfPossible() {
        surface?.stop()
        surface = nil
        viewController = nil
        window?.isHidden = true
        window?.windowScene = nil
        window = nil
    }
}
