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
            
        case .surface(_, let new):
            
            scene.set(surface: new)
            
        case .water(_, let new):
            
            scene.set(water: new)
        }
    }
    
    func undo(in scene: EditorScene) {
        
        switch self {
            
        case .surface(let old, _):
            
            scene.set(surface: old)
            
        case .water(let old, _):
            
            scene.set(water: old)
        }
    }
}
