//
//  Tool.swift
//  Trellis
//
//  Created by Zack Brown on 17/12/2026.
//

import AppKit
import NSColorCrayola

public enum Tool: CaseIterable, Identifiable {
    
    case bridges
    case buildings
    
    case foliage
    case footpath
    
    case portals
    
    case stairs
    case surface
    
    case water
    
    public var id: String {
        
        switch self {
            
        case .bridges: "Bridges"
        case .buildings: "Builings"
        case .foliage: "Foliage"
        case .footpath: "Footpath"
        case .portals: "Portals"
        case .stairs: "Stairs"
        case .surface: "Surface"
        case .water: "Water"
        }
    }
    
    public var color: NSColor {
        
        switch self {
            
        case .bridges: .init(.antiqueBrass)
        case .buildings: .init(.brickRed)
        case .foliage: .init(.fern)
        case .footpath: .init(.graniteGray)
        case .portals: .init(.mistyMoss)
        case .stairs: .init(.macaroniCheese)
        case .surface: .init(.dirt)
        case .water: .init(.pacificBlue)
        }
    }
    
    public var image: NSImage? {
        
        switch self {
            
        case .bridges: .init(icon: .bridge)
        case .buildings: .init(icon: .building)
        case .foliage: .init(icon: .switch)
        case .footpath: .init(icon: .path)
        case .portals: .init(icon: .switch)
        case .stairs: .init(icon: .switch)
        case .surface: .init(icon: .mountain)
        case .water: .init(icon: .waves)
        }
    }
}
