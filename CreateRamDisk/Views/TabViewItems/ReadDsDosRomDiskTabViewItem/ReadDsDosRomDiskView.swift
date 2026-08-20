//
//  ReadDsDosRomDiskView.swift
//  DsDos-RamDisk
//
//  Created by Алексей Химунин on 21.07.2026.
//

import AppKit

class ReadDsDosRomDiskView: NSView {
    var scrollView = ReadDsDosRomDiskScrollView(frame: .zero)
    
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
        
        addSubview(scrollView)
    }
    
    override func resizeSubviews(withOldSize oldSize: NSSize) {
        super.resizeSubviews(withOldSize: oldSize)
        
        let selfSize = self.frame.size
        
        let padding: CGFloat = 16
        let contentWidth = selfSize.width - 2 * padding
        
        let scrollViewHeight = selfSize.height - 2 * padding
        let scrollViewFrame = CGRect(x: padding, y: padding, width: contentWidth, height: scrollViewHeight)
        scrollView.frame = scrollViewFrame
    }
}
