//
//  RootView.swift
//  MacOS-CreateRamDisk-1
//
//  Created by Алексей Химунин on 19.09.2025.
//

import AppKit

class RootView: NSView {
    var onSizeChange: (() -> Void)?
    private var tabsView: TabsView!
    
    override init(frame frameRect: NSRect) {
        super.init(frame: frameRect)
        initView()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        initView()
    }
    
    private func initView(){
        wantsLayer = true
        
        //self.layer?.backgroundColor = NSColor.green.cgColor
        
        tabsView = TabsView(frame: .zero)
        addSubview(tabsView)
    }
    
//    override func subview
    
    override func draw(_ dirtyRect: NSRect) {
        super.draw(dirtyRect)
        onSizeChange?()
        displayIfNeeded()
    }
    
    override func resizeSubviews(withOldSize oldSize: NSSize) {
        super.resizeSubviews(withOldSize: oldSize)
        
        let selfSize = self.frame.size
        
        let tabsViewFrame = CGRect(x: 0, y: 0, width: selfSize.width, height: selfSize.height)
        tabsView.frame = tabsViewFrame
    }
}
