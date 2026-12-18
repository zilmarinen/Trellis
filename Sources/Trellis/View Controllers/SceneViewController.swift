//
//  SceneViewController.swift
//  Trellis
//
//  Created by Zack Brown on 17/12/2026.
//

import AppKit
import Deltille
import Foundation
import Proscenium

public protocol SceneViewControllerDataSource: @MainActor AnyObject {

    func undoManager(for controller: SceneViewController) -> UndoManager?
}

public protocol SceneViewControllerDelegate: @MainActor AnyObject {
    
    func sceneViewController(didApplyCommand controller: SceneViewController)
    func sceneViewController(didUndoCommand controller: SceneViewController)
}

public class SceneViewController: NSViewController {
    
    // MARK: Gesture Recognizers
    
    private lazy var leftClickGestureRecognizer = with(NSClickGestureRecognizer()) {
        
        $0.target = self
        $0.action = #selector(clickGestureRecognizer(_:))
        $0.buttonMask = ButtonMask.left.rawValue
    }
    
    private lazy var rightClickGestureRecognizer = with(NSClickGestureRecognizer()) {
        
        $0.target = self
        $0.action = #selector(clickGestureRecognizer(_:))
        $0.buttonMask = ButtonMask.right.rawValue
    }
    
    private lazy var panGestureRecognizer = with(NSPanGestureRecognizer()) {
        
        $0.target = self
        $0.action = #selector(panGestureRecognizer(_:))
        $0.buttonMask = ButtonMask.both.rawValue
    }
    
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
    
    private lazy var sceneView = with(SceneView(sceneManager.scene)) {
        
        $0.translatesAutoresizingMaskIntoConstraints = false
    }
    
    private lazy var sceneManager = SceneManager(.x2,
                                                 dataSource?.undoManager(for: self),
                                                 self)
    
    private lazy var viewModel = ViewModel(sceneManager)
    
    private weak var dataSource: SceneViewControllerDataSource?
    private weak var delegate: SceneViewControllerDelegate?
    
    public required init(_ dataSource: SceneViewControllerDataSource,
                         _ delegate: SceneViewControllerDelegate) {
        
        self.dataSource = dataSource
        self.delegate = delegate
        
        super.init(nibName: nil,
                   bundle: nil)
    }
    
    @available(*, unavailable)
    public required init?(coder _: NSCoder) {
        
        fatalError("init(coder:) has not been implemented")
    }
    
    override public func viewDidLoad() {
        
        super.viewDidLoad()
        
        view.addSubview(sceneView)
        view.addSubview(toolButton)
        view.addSubview(optionsButton)
        view.addSubview(cursorControl)
        view.addSubview(viewButton)
        
        sceneView.addGestureRecognizer(panGestureRecognizer)
        sceneView.addGestureRecognizer(leftClickGestureRecognizer)
        sceneView.addGestureRecognizer(rightClickGestureRecognizer)
        
        NSLayoutConstraint.activate([sceneView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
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
                                                                       constant: -.padding)])
    }
}

public extension SceneViewController {
    
    // MARK: Keyboard Events
    
    override func keyDown(with event: NSEvent) {
        
        guard !event.isARepeat,
              let keyCode = KeyCode(rawValue: event.keyCode) else { return }
        
        switch keyCode {
            
        case .one: sceneManager.update(zoomLevel: .x1)
        case .two: sceneManager.update(zoomLevel: .x2)
        case .three: sceneManager.update(zoomLevel: .x4)
        default:
            
            return super.keyDown(with: event)
        }
        
        sceneView.becomeDirty()
    }
    
    // MARK: Mouse / Trackpad Events
    
    override func mouseMoved(with event: NSEvent) {
        
        super.mouseMoved(with: event)
        
        let point = sceneView.convert(event.locationInWindow,
                                      from: nil)
        
        cursorControl.hit = sceneView.hit(point)
    }
    
    override func scrollWheel(with event: NSEvent) {
        
        super.scrollWheel(with: event)
        
        guard event.hasPreciseScrollingDeltas,
              event.phase != [] || event.momentumPhase != [] else {
            
            guard abs(event.scrollingDeltaX) > 0.0 else { return }
            
            let alternate = event.modifierFlags.contains(.shift)
            
            return pan(camera: .init(x: alternate ? 0.0 : event.scrollingDeltaX,
                                     y: alternate ? event.scrollingDeltaX : 0.0))
        }
        
        pan(camera: .init(x: event.scrollingDeltaX,
                          y: event.scrollingDeltaY))
    }
}

extension SceneViewController: @MainActor SceneManagerDelegate {
    
    internal func sceneManager(didApplyCommand manager: SceneManager) {
        
        sceneView.becomeDirty()
        
        delegate?.sceneViewController(didApplyCommand: self)
    }
    
    internal func sceneManager(didUndoCommand manager: SceneManager) {
        
        sceneView.becomeDirty()
        
        delegate?.sceneViewController(didUndoCommand: self)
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
    
    @objc
    func clickGestureRecognizer(_ sender: NSClickGestureRecognizer) {
        
        let point = sender.location(in: sceneView)
        
        let hit = sceneView.hit(point)
        
        switch sender {
            
        case leftClickGestureRecognizer:
            
            viewModel.handle(leftClick: hit)
            
        case rightClickGestureRecognizer:
            
            viewModel.handle(rightClick: hit)
            
        default: fatalError("Invalid sender")
        }
        
        sceneView.becomeDirty()
    }
    
    @objc
    func panGestureRecognizer(_ sender: NSPanGestureRecognizer) {
        
        let translation = panGestureRecognizer.translation(in: sceneView)
        
        sender.setTranslation(.zero,
                              in: sceneView)
        
        pan(camera: .init(x: translation.x,
                          y: -translation.y))
    }
    
    func presentToolsMenu(_ sender: NSButton) {
        
        let menu = ToolMenu(viewModel.tool) { [weak self] tool in
            
            guard let self else { return }
            
            viewModel.update(tool: tool)
            
            toolButton.image = tool.image
            toolButton.title = tool.id
            toolButton.bezelColor = tool.color
        }
        
        menu.popUp(positioning: menu.items.last,
                   at: sender.bounds.origin,
                   in: sender)
    }
    
    func presentToolOptions(_: NSButton) {}
    
    func presentViewOptions(_: NSButton) {}
}

// MARK: Camera

private extension SceneViewController {
    
    func pan(camera delta: CGPoint) {
        
        let previous = sceneView.focus
        
        sceneView.pan(delta)
        
        let current = sceneView.focus
        
        guard previous != current else { return }
        
        viewModel.update(focus: current)
    }
}
