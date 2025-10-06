//
//  OrganicExternalScreenSceneManager.swift
//  TestScreenMirroring
//
//  Created by Aleksei Savelev on 10/6/25.
//

import Foundation

protocol OrganicExternalScreenSceneUpdatesListenerDelegate : AnyObject {
    func onSceneAdded(id: String)
    func onSceneRemoved(id: String)
}

class Weak<T: AnyObject> {
    weak var value: T?
    init (_ value: T) {
        self.value = value
    }
}

class OrganicExternalScreenSceneManager {
    static let shared = OrganicExternalScreenSceneManager()
    
    private init() {}
    
    private var listeners = NSHashTable<AnyObject>.weakObjects()
    
    func registerUpdatesListener(_ listener: OrganicExternalScreenSceneUpdatesListenerDelegate) {
        listeners.add(listener)
    }
    
    func removeUpdatesListener(_ listener: OrganicExternalScreenSceneUpdatesListenerDelegate) {
        listeners.remove(listener)
    }
    
    func notifyOnSceneCreated(id: String) {
        for case let listener as OrganicExternalScreenSceneUpdatesListenerDelegate in listeners.allObjects {
            listener.onSceneAdded(id: id)
        }
    }
    
    func notifyOnSceneRemoved(id: String) {
        for case let listener as OrganicExternalScreenSceneUpdatesListenerDelegate in listeners.allObjects {
            listener.onSceneRemoved(id: id)
        }
    }
}
