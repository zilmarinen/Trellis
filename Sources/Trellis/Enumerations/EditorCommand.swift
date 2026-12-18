//
//  EditorCommand.swift
//  Trellis
//
//  Created by Zack Brown on 17/12/2026.
//

import Harvest

@MainActor
internal enum EditorCommand {
    
    case surface(old: SurfaceVertex,
                 new: SurfaceVertex)
    
    case water(old: WaterTile,
               new: WaterTile)
}

internal extension EditorCommand {
    
    func apply(in scene: EditorScene) {
        
        switch self {
            
        case let .surface(_, new):
            
            scene.set(surface: new)
            
        case let .water(_, new):
            
            scene.set(water: new)
        }
    }
    
    func undo(in scene: EditorScene) {
        
        switch self {
            
        case let .surface(old, _):
            
            scene.set(surface: old)
            
        case let .water(old, _):
            
            scene.set(water: old)
        }
    }
}
