//
//  CreateOrDosRomDiskTableViewCell.swift
//  MacOS-CreateRamDisk-1
//
//  Created by Алексей Химунин on 20.09.2025.
//

import AppKit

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
        customLabel.font = NSFont.systemFont(ofSize: 20)
        addSubview(customLabel)
    }
    
    override func draw(_ dirtyRect: NSRect) {
        super.draw(dirtyRect)
        
        let selfSize = self.bounds.size
        customLabel.frame = CGRect(x: 0, y: 0, width: selfSize.width, height: selfSize.height)
    }
    
    var stringValue: String? {
        didSet {
            customLabel.stringValue = stringValue ?? ""
        }
    }
}
