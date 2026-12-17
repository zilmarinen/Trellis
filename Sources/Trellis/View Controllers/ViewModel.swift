//
//  ViewModel.swift
//  Trellis
//
//  Created by Zack Brown on 17/12/2026.
//

@MainActor
internal class ViewModel {
    
    private(set) var tool: Tool = .surface
    
    private(set) var zoomLevel: ZoomLevel = .x2
}

internal extension ViewModel {
    
    // MARK: Tool
    
    func update(tool value: Tool) {
        
        tool = value
    }
    
    // MARK: Zoom Level
    
    func update(zoomLevel value: ZoomLevel) {
        
        zoomLevel = value
    }
}
