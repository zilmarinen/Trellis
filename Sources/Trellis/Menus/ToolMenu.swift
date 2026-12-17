//
//  ToolMenu.swift
//  Trellis
//
//  Created by Zack Brown on 17/12/2026.
//

import AppKit

internal class ToolMenu: NSMenu {
    
    internal typealias ToolMenuCallback = ((Tool) -> Void)?
    
    private let callback: ToolMenuCallback
    
    internal required init(_ selectedTool: Tool,
                           _ callback: ToolMenuCallback) {
        
        self.callback = callback
        
        super.init(title: "Tools")
        
        addItem(.sectionHeader(title: title))
        
        for tool in Tool.allCases {
            
            guard tool != selectedTool else { continue }
            
            let item = NSMenuItem(tool: tool,
                                  target: self,
                                  action: #selector(menuItem(_:)))
            
            addItem(item)
        }
        
        addItem(.separator())
        addItem(.init(tool: selectedTool,
                      target: self,
                      action: #selector(menuItem(_:))))
    }
    
    @available(*, unavailable)
    required public init(coder: NSCoder) {
        
        fatalError("init(coder:) has not been implemented")
    }
}

internal extension ToolMenu {
    
    @objc
    func menuItem(_ sender: NSMenuItem) {
        
        guard let tool = sender.representedObject as? Tool else { return }
        
        callback?(tool)
    }
}
