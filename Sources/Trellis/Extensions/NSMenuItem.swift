//
//  NSMenuItem.swift
//  Trellis
//
//  Created by Zack Brown on 17/12/2026.
//

import AppKit

internal extension NSMenuItem {
    
    convenience init(tool: Tool,
                     target: AnyObject? = nil,
                     action: Selector? = nil) {
        
        self.init(title: tool.id,
                  action: action,
                  keyEquivalent: "")
        
        self.target = target
        self.toolTip = tool.id
        self.image = tool.image
        self.preferredImageVisibility = .visible
        self.representedObject = tool
    }
}
