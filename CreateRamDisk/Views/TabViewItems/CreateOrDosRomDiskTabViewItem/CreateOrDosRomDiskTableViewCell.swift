//
//  CreateOrDosRomDiskTableViewCell.swift
//  MacOS-CreateRamDisk-1
//
//  Created by Алексей Химунин on 20.09.2025.
//

import AppKit

struct CreateOrDosRomDiskTableViewCellData {
    let value: String?
    let font: NSFont?
    let color: NSColor?
    let bgColor: NSColor?
}

class CreateOrDosRomDiskTableViewCell: NSTableCellView {
    let customLabel = NSTextField(labelWithString: "")
    
    override init(frame frameRect: NSRect) {
        super.init(frame: frameRect)
        setupViews()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        setupViews()
    }

    private func setupViews() {
        wantsLayer = true
        customLabel.font = NSFont.systemFont(ofSize: 20)
        addSubview(customLabel)
    }
    
//    override func draw(_ dirtyRect: NSRect) {
//        super.draw(dirtyRect)
//        
//        let selfSize = self.bounds.size
//        customLabel.frame = CGRect(x: 0, y: 0, width: selfSize.width, height: selfSize.height)
//    }
    
    override func resizeSubviews(withOldSize oldSize: NSSize) {
        super.resizeSubviews(withOldSize: oldSize)
        
        var textSize = self.bounds.size
        if let cell = customLabel.cell {
            let maximumAvailableRect = NSRect(x: 0, y: 0, width: CGFloat.infinity, height: CGFloat.infinity)
            let perfectCellSize = cell.cellSize(forBounds: maximumAvailableRect)
            textSize.height = perfectCellSize.height
        }
        
        let customLabelTop = 0.5 * (self.bounds.height - textSize.height)
        let customLabelFrame = CGRect(x: 0, y: customLabelTop, width: textSize.width, height: textSize.height)
        customLabel.frame = customLabelFrame
    }
    
    var stringValue: String? {
        didSet {
            customLabel.stringValue = stringValue ?? ""
        }
    }
    
    var data: CreateOrDosRomDiskTableViewCellData? {
        didSet {
            customLabel.stringValue = data?.value ?? ""
            if let color = data?.color {
                customLabel.textColor = color
            }
            if let bgColor = data?.bgColor {
                self.layer?.backgroundColor = bgColor.cgColor
            }
            if let font = data?.font {
                customLabel.font = font
            }
        }
    }
}
