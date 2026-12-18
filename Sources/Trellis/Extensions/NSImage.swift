//
//  NSImage.swift
//  Trellis
//
//  Created by Zack Brown on 17/12/2026.
//

import AppKit

internal extension NSImage {
    
    enum Icon: String {
        
        case bridge = "distribute.horizontal"
        case building
        
        case mountain = "mountain.2"
        
        case path = "point.topleft.down.to.point.bottomright.curvepath"
        
        case slider = "slider.horizontal.3"
        case `switch` = "switch.2"
        
        case tree
        
        case waves = "water.waves"
    }
    
    convenience init?(icon: Icon) {
        
        self.init(systemSymbolName: icon.rawValue,
                  accessibilityDescription: icon.rawValue)
    }
}
