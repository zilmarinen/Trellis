//
//  SceneViewController.swift
//  Trellis
//
//  Created by Zack Brown on 17/12/2026.
//

import AppKit
import Proscenium

public class SceneViewController: NSViewController {
    
    // MARK: Controls
        
    private lazy var toolButton = with(NSButton()) {
        
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.font = .monospacedDigitSystemFont(ofSize: NSFont.smallSystemFontSize,
                                             weight: .regular)
        $0.setButtonType(.momentaryPushIn)
        $0.isBordered = true
        $0.refusesFirstResponder = true
        $0.target = self
        $0.action = #selector(button(_:))
        $0.image = viewModel.tool.image
        $0.title = viewModel.tool.id
        $0.bezelColor = viewModel.tool.color
        $0.imageHugsTitle = true
        $0.imagePosition = .imageLeading
    }
    
    private lazy var optionsButton = with(NSButton()) {
        
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.font = .monospacedDigitSystemFont(ofSize: NSFont.smallSystemFontSize,
                                             weight: .regular)
        $0.setButtonType(.momentaryPushIn)
        $0.isBordered = true
        $0.refusesFirstResponder = true
        $0.target = self
        $0.action = #selector(button(_:))
        $0.image = .init(icon: .slider)
    }
    
    private lazy var cursorControl = with(CursorControl()) {
            
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.refusesFirstResponder = true
    }
    
    private lazy var viewButton = with(NSButton()) {
        
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.font = .monospacedDigitSystemFont(ofSize: NSFont.smallSystemFontSize,
                                             weight: .regular)
        $0.setButtonType(.momentaryPushIn)
        $0.isBordered = true
        $0.refusesFirstResponder = true
        $0.target = self
        $0.action = #selector(button(_:))
        $0.image = .init(icon: .switch)
    }
    
    private lazy var sceneView = with(SceneView()) {
        
        $0.scene.grid = .init(viewModel.zoomLevel.lattice)
    }
    
    private let viewModel: ViewModel
    
    public required init() {
        
        self.viewModel = .init()
        
        super.init(nibName: nil,
                   bundle: nil)
    }
    
    @available(*, unavailable)
    required public init?(coder: NSCoder) {
        
        fatalError("init(coder:) has not been implemented")
    }
    
    public override func viewDidLoad() {
        
        super.viewDidLoad()
        
        view.addSubview(sceneView)
        view.addSubview(toolButton)
        view.addSubview(optionsButton)
        view.addSubview(cursorControl)
        view.addSubview(viewButton)
        
        NSLayoutConstraint.activate([
            
            sceneView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            sceneView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            sceneView.topAnchor.constraint(equalTo: view.topAnchor),
            sceneView.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            
            toolButton.centerYAnchor.constraint(equalTo: cursorControl.centerYAnchor),
            toolButton.leftAnchor.constraint(equalTo: view.leftAnchor,
                                             constant: .padding),
             
            optionsButton.centerYAnchor.constraint(equalTo: cursorControl.centerYAnchor),
            optionsButton.leftAnchor.constraint(equalTo: toolButton.rightAnchor,
                                                constant: .padding),
            
            cursorControl.bottomAnchor.constraint(equalTo: view.bottomAnchor,
                                                  constant: -.spacing),
            cursorControl.rightAnchor.constraint(equalTo: viewButton.leftAnchor,
                                                 constant: -.spacing),
                                                 
            viewButton.centerYAnchor.constraint(equalTo: cursorControl.centerYAnchor),
            viewButton.widthAnchor.constraint(equalToConstant: .buttonSize),
            viewButton.rightAnchor.constraint(equalTo: view.rightAnchor,
                                              constant: -.padding)
        ])
    }
}

private extension SceneViewController {
    
    @objc
    func button(_ sender: NSButton) {
        
        switch sender {
            
        case toolButton:
            
            presentToolsMenu(sender)
            
        case optionsButton:
            
            presentToolOptions(sender)
            
        case viewButton:
            
            presentViewOptions(sender)
            
        default: fatalError("Invalid sender")
        }
    }
    
    func presentToolsMenu(_ sender: NSButton) {
        
        let menu = ToolMenu(viewModel.tool) { [weak self] tool in
            
            guard let self else { return }
            
            self.viewModel.update(tool: tool)
            
            self.toolButton.image = tool.image
            self.toolButton.title = tool.id
            self.toolButton.bezelColor = tool.color
        }
        
        menu.popUp(positioning: menu.items.last,
                   at: sender.bounds.origin,
                   in: sender)
    }
    
    func presentToolOptions(_ sender: NSButton) {
        
    }
    
    func presentViewOptions(_ sender: NSButton) {
        
    }
}
