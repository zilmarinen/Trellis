//
//  ViewModel.swift
//  Trellis
//
//  Created by Zack Brown on 17/12/2026.
//

import Deltille
import Harvest

@MainActor
internal class ViewModel {
    
    private(set) var tool: Tool = .surface
    
    private(set) var focus: Triangle = .zero
    
    private(set) var zoomLevel: ZoomLevel = .x2
    
    internal lazy var scene = EditorScene(zoomLevel.lattice)
}

internal extension ViewModel {
    
    // MARK: Focus
    
    func update(focus value: Triangle) {
        
        focus = value
    }
    
    // MARK: Tool
    
    func update(tool value: Tool) {
        
        tool = value
    }
    
    // MARK: Zoom Level
    
    func update(zoomLevel value: ZoomLevel) {
        
        zoomLevel = value
        
        scene.grid = .init(zoomLevel.lattice)
    }
}
