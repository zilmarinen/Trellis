//
//  CursorMode.swift
//  Trellis
//
//  Created by Zack Brown on 17/12/2026.
//

internal enum CursorMode: Identifiable {
    
    case tile
    case vertex
    
    public var id: String {
        
        switch self {
            
        case .tile: "T"
        case .vertex: "V"
        }
    }
}
