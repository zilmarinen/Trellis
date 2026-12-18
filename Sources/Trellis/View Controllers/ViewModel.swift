//
//  ViewModel.swift
//  Trellis
//
//  Created by Zack Brown on 17/12/2026.
//

import Deltille
import Foundation
import Harvest
import Proscenium

@MainActor
internal class ViewModel {
    
    private(set) var focus: Triangle = .zero
    
    private(set) var tool: Tool = .surface
    private(set) var biome: Biome = .scrubland
    private(set) var fluid: Fluid = .river
    
    internal let sceneManager: SceneManager
    
    internal init(_ undoManager: UndoManager?) {
        
        self.sceneManager = .init(.x2,
                                  undoManager)
    }
}

internal extension ViewModel {
    
    // MARK: Mouse / Trackpad Events
    
    func handle(leftClick hit: Hit) {
        
        switch tool {
            
        case .surface:
            
            sceneManager.surface(elevate: biome,
                                 keys: hit.vertex.vertices + [hit.vertex])
            
        case .water:
            
            sceneManager.water(elevate: fluid,
                               keys: hit.vertex.tiles)
            
        default: break
        }
    }
    
    func handle(rightClick hit: Hit) {
        
        switch tool {
            
        case .surface:
            
            sceneManager.surface(lower: hit.vertex.vertices + [hit.vertex])
            
        case .water:
            
            sceneManager.water(lower: hit.vertex.tiles)
            
        default: break
        }
    }
}

internal extension ViewModel {
    
    // MARK: Biome
    
    func update(biome value: Biome) {
        
        biome = value
    }
    
    // MARK: Focus
    
    func update(focus value: Triangle) {
        
        focus = value
    }
    
    // MARK: Fluid
    
    func update(fluid value: Fluid) {
        
        fluid = value
    }
    
    // MARK: Tool
    
    func update(tool value: Tool) {
        
        tool = value
    }
    
    // MARK: Zoom Level
    
    func update(zoomLevel value: ZoomLevel) {
        
        sceneManager.update(zoomLevel: value)
    }
}
