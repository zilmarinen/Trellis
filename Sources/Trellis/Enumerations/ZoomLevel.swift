//
//  ZoomLevel.swift
//  Trellis
//
//  Created by Zack Brown on 17/12/2026.
//

internal enum ZoomLevel: CaseIterable, Identifiable {
    
    case x1
    case x2
    case x4
    
    internal var id: String {
        
        switch self {
            
        case .x1: "x1"
        case .x2: "x2"
        case .x4: "x4"
        }
    }
    
    internal var lattice: Double {
        
        switch self {
            
        case .x1: 4.0
        case .x2: 8.0
        case .x4: 16.0
        }
    }
}
