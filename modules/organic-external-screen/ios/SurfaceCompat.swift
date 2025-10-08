//
//  SurfaceCompat.swift
//  Pods
//
//  Created by Aleksei Savelev on 10/8/25.
//

import React
import Expo

protocol Surface {
    init(appName: String, windowScene: UIWindowScene)
    func start()
    func stop()
    func view() throws -> UIView
}

class SurfaceNewArch : Surface {
    private var surfaceView: RCTSurfaceHostingProxyRootView?
    
    required init(appName: String, windowScene: UIWindowScene) {
        guard let appDelegate = (UIApplication.shared.delegate as? ExpoAppDelegate),
              let factory = (appDelegate.factory?.rootViewFactory as? ExpoReactRootViewFactory) else { return }
        
        let props = [
            "width": windowScene.screen.bounds.width,
            "height": windowScene.screen.bounds.height
        ]
        
        let view = factory.superView(withModuleName: appName, initialProperties: props, launchOptions: props)
        
        if let surfaceView = view as? RCTSurfaceHostingProxyRootView {
            print("Surface View created")
            self.surfaceView = surfaceView
        }
    }
    
    func start() {
//        surfaceView?.surface.start()
    }
    
    func stop() {
//        surfaceView?.surface.stop()
    }
    
    func view() throws -> UIView {
        guard let rootView = surfaceView else {
            throw Exception(
                name: "InvalidContext",
                description: "NewArch is not supported yet for external screen"
            )
        }
        
        return rootView
    }
}

class SurfaceOldArch : Surface {
    private var surface: RCTSurface?
    
    required init(appName: String, windowScene: UIWindowScene) {
        guard let appDelegate = (UIApplication.shared.delegate as? ExpoAppDelegate),
              let bridge = appDelegate.factory?.rootViewFactory.bridge else { return }
        
        let surface = RCTSurface(
            bridge: bridge,
            moduleName: appName,
            initialProperties: [
                "width": windowScene.screen.bounds.width,
                "height": windowScene.screen.bounds.height
            ]
        )
        
        surface.setMinimumSize(
            CGSize(width: windowScene.screen.bounds.width, height: windowScene.screen.bounds.height),
            maximumSize: CGSize(width: windowScene.screen.bounds.width, height: windowScene.screen.bounds.height)
        )
        
        self.surface = surface
    }
    
    func start() {
        surface?.start()
    }
    
    func stop() {
        if  let appDelegate = (UIApplication.shared.delegate as? ExpoAppDelegate),
            let bridge = appDelegate.factory?.rootViewFactory.bridge,
            let surface = self.surface {
            surface.unmountReactComponent(with: bridge, rootViewTag: surface.rootViewTag)
            surface.stop()
        }
    }
    
    func view() throws -> UIView {
        guard let surface = self.surface else {
            throw Exception(
                name: "InvalidContext",
                description: "Surface is not created"
            )
        }
        
        return surface.view()
    }
}

class SurfaceCompat : Surface {
    private var isNewArchEnabled = false
    private var surfaceNewArch: SurfaceNewArch?
    private var surfaceOldArch: SurfaceOldArch?
    
    required init(appName: String, windowScene: UIWindowScene) {
        if let appDelegate = (UIApplication.shared.delegate as? ExpoAppDelegate) {
            isNewArchEnabled = appDelegate
                .factory?
                .delegate?
                .newArchEnabled() ?? false
        }
        if (isNewArchEnabled) {
            surfaceNewArch = .init(appName: appName, windowScene: windowScene)
        } else {
            surfaceOldArch = .init(appName: appName, windowScene: windowScene)
        }
        
    }
    
    func start() {
        if let surface = surfaceNewArch {
            surface.start()
            return
        }
        
        surfaceOldArch?.start()
    }
    
    func stop() {
        if let surface = surfaceNewArch {
            surface.stop()
            return
        }
        
        surfaceOldArch?.stop()
    }
    
    func view() throws -> UIView {
        if let surface = surfaceNewArch {
            return try surface.view()
        }
        
        guard let surface = self.surfaceOldArch else {
            throw Exception(
                name: "InvalidContext",
                description: "Surface is not created"
            )
        }
        
        return try surface.view()
    }
}
