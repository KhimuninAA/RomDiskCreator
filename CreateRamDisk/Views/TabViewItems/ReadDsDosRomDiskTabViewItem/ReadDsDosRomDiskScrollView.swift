//
//  ReadDsDosRomDiskScrollView.swift
//  DsDos-RamDisk
//
//  Created by Алексей Химунин on 21.07.2026.
//

import AppKit

class ReadDsDosRomDiskScrollView: NSScrollView {
    var onAddFiles: (( _ : [URL]) -> Void)?
    
    let readDsDosRomDiskTableView = ReadDsDosRomDiskTableView(frame: .zero)
    
    override init(frame frameRect: NSRect) {
        super.init(frame: frameRect)
        initView()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        initView()
    }
    
    private func initView(){
        registerForDraggedTypes([.fileURL])
        wantsLayer = true
        self.documentView = readDsDosRomDiskTableView
        self.hasVerticalScroller = true
    }
    
    override func draggingEntered(_ sender: NSDraggingInfo) -> NSDragOperation {
        if sender.draggingPasteboard.canReadObject(forClasses: [NSURL.self]) {
            return .copy // Or .link, .move, etc., depending on desired operation
        }
        return []
    }
    
    override func performDragOperation(_ sender: NSDraggingInfo) -> Bool {
        guard let files = sender
            .draggingPasteboard
            .readObjects(forClasses: [NSURL.self])?
            .compactMap({ $0 as? URL })
        else { return false }
        
        onAddFiles?(files)
        
        return true
    }
}
