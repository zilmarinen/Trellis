//
//  SceneManager.swift
//  Trellis
//
//  Created by Zack Brown on 17/12/2026.
//

import Deltille
import Foundation
import Harvest
import Proscenium

internal protocol SceneManagerDelegate: @MainActor AnyObject {
    
    func sceneManager(didApplyCommand manager: SceneManager)
    
    func sceneManager(didUndoCommand manager: SceneManager)
}

@MainActor
internal class SceneManager {
    
    private(set) var zoomLevel: ZoomLevel
    
    internal let scene: EditorScene
    private let undoManager: UndoManager?
    private weak var delegate: SceneManagerDelegate?
    
    internal init(_ zoomLevel: ZoomLevel,
                  _ undoManager: UndoManager?,
                  _ delegate: SceneManagerDelegate) {
        
        self.zoomLevel = zoomLevel
        self.undoManager = undoManager
        self.delegate = delegate
        
        self.scene = .init(zoomLevel.lattice)
    }
}

internal extension SceneManager {
    
    // MARK: Surface
    
    func surface(elevate biome: Biome,
                 keys: [Triangle.Vertex]) {
        
        apply(keys.map {
            
            let existing = scene.sample(surface: $0) ?? .init(empty: $0,
                                                              biome)
            
            return .surface(old: existing,
                            new: .init($0,
                                       existing.biome,
                                       existing.elevation + 1))
        })
    }
    
    func surface(lower keys: [Triangle.Vertex]) {
        
        apply(keys.map {
            
            let existing = scene.sample(surface: $0) ?? .init(empty: $0)
            
            return .surface(old: existing,
                            new: .init($0,
                                       existing.biome,
                                       existing.elevation - 1))
        })
    }
    
    func surface(paint biome: Biome,
                 keys: [Triangle.Vertex]) {
        
        apply(keys.map {
            
            let existing = scene.sample(surface: $0) ?? .init(empty: $0,
                                                              biome)
            
            return .surface(old: existing,
                            new: .init($0,
                                       biome,
                                       existing.elevation))
        })
    }
}

internal extension SceneManager {
 
    //MARK: Water
    
    func water(elevate fluid: Fluid,
               keys: [Triangle]) {
        
        apply(keys.map {
            
            let existing = scene.sample(water: $0) ?? .init(empty: $0,
                                                            fluid)
            
            return .water(old: existing,
                          new: .init($0,
                                     existing.fluid,
                                     existing.elevation + 1))
        })
    }
    
    func water(lower keys: [Triangle]) {
        
        apply(keys.map {
            
            let existing = scene.sample(water: $0) ?? .init(empty: $0)
            
            return .water(old: existing,
                          new: .init($0,
                                     existing.fluid,
                                     existing.elevation - 1))
        })
    }
}

internal extension SceneManager {
    
    // MARK: Zoom Level
    
    func update(zoomLevel value: ZoomLevel) {
        
        zoomLevel = value
        
        scene.grid = .init(zoomLevel.lattice)
    }
}

private extension SceneManager {
    
    func apply(_ commands: [EditorCommand]) {
        
        undoManager?.beginUndoGrouping()
        
        for command in commands {
            
            command.apply(in: scene)
        }
        
        undoManager?.registerUndo(withTarget: self) { target in
            
            target.undo(commands)
        }
        
        undoManager?.endUndoGrouping()
        
        delegate?.sceneManager(didApplyCommand: self)
    }
    
    func undo(_ commands: [EditorCommand]) {
        
        for command in commands {
            
            command.undo(in: scene)
        }
        
        undoManager?.registerUndo(withTarget: self) { target in
            
            target.apply(commands)
        }
        
        delegate?.sceneManager(didUndoCommand: self)
    }
}
