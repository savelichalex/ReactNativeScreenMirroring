//
//  OrganicExternalScreenModule.swift
//  TestScreenMirroring
//
//  Created by Aleksei Savelev on 10/6/25.
//

import ExpoModulesCore

let ORGANIC_EXTERNAL_SCREEN_ON_SCENES_POOL_CHANGED = "OrganicExternalScreen_scenesPoolChanged"

public class OrganicExternalScreenModule: Module, OrganicExternalScreenSceneUpdatesListenerDelegate {
  public func definition() -> ModuleDefinition {
    Name("OrganicExternalScreen")
    
    Property("scenesPool") {
      return Array(self.scenesPool)
    }
    
    Events(ORGANIC_EXTERNAL_SCREEN_ON_SCENES_POOL_CHANGED)
    
    AsyncFunction("showIfPossible") { (sceneId: String) in
      self.showIfPossible(id: sceneId)
    }.runOnQueue(.main)
    
    AsyncFunction("hideIfPossible") { (sceneId: String) in
      self.hideIfPossible(id: sceneId)
    }.runOnQueue(.main)
    
    OnCreate {
      OrganicExternalScreenSceneManager.shared.registerUpdatesListener(self)
    }
    
    OnDestroy {
      OrganicExternalScreenSceneManager.shared.removeUpdatesListener(self)
    }
  }
  
  private var scenesPool = Set<String>()
  
  func onSceneAdded(id: String) {
    scenesPool.insert(id)
    
    sendEvent(ORGANIC_EXTERNAL_SCREEN_ON_SCENES_POOL_CHANGED)
  }
  
  func onSceneRemoved(id: String) {
    scenesPool.remove(id)
    
    sendEvent(ORGANIC_EXTERNAL_SCREEN_ON_SCENES_POOL_CHANGED)
  }
  
  func findExternalScene(id: String) -> OrganicExternalScreenScreenSceneDelegate? {
    let possibleScene = UIApplication.shared.connectedScenes.first(where: { $0.session.persistentIdentifier == id })
    
    guard let scene = possibleScene else {
      return nil
    }
    
    return scene.delegate as? OrganicExternalScreenScreenSceneDelegate
  }
  
  func showIfPossible(id: String) {
    guard let sceneDelegate = findExternalScene(id: id) else {
      return;
    }
    
    sceneDelegate.showIfPossible("ExternalScreen")
  }
  
  func hideIfPossible(id: String) {
    guard let sceneDelegate = findExternalScene(id: id) else {
      return;
    }
    
    sceneDelegate.hideIfPossible()
  }
}
