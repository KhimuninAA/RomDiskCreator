//
//  CreateOrDosRomDiskTableStatusView.swift
//  MacOS-CreateRamDisk-1
//
//  Created by Алексей Химунин on 20.09.2025.
//

import AppKit

class CreateOrDosRomDiskTableStatusView: NSView {
    var addButton: NSButton!
    var deleteButton: NSButton!
    var progressBarView: NSProgressIndicator!
    let customLabel = NSTextField(labelWithString: "")
    
    var onDeleteItem: (() -> Void)?
    var onAddItem: ((_ : URL) -> Void)?
    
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
        
        layer?.backgroundColor = NSColor.white.cgColor
        
        layer?.borderWidth = 1
        layer?.borderColor = NSColor.init(red: 0.90, green: 0.90, blue: 0.90, alpha: 1).cgColor
        //NSColor.init(red: 0.96, green: 0.96, blue: 0.96, alpha: 1).cgColor //245
        
        addButton = NSButton(frame: .zero)
        addButton.imageScaling = .scaleProportionallyUpOrDown
        addButton.image = NSImage(named: "AddBtnImage")
        addButton.imagePosition = .imageOnly
        addButton.isBordered = false
        addButton.bezelStyle = .shadowlessSquare
        addButton.target = self
        addButton.action = #selector(addButtonClicked(_:))
        addSubview(addButton)
        
        deleteButton = NSButton(frame: .zero)
        deleteButton.imageScaling = .scaleProportionallyUpOrDown
        deleteButton.image = NSImage(named: "DeleteBtnImage")
        deleteButton.imagePosition = .imageOnly
        deleteButton.isBordered = false
        deleteButton.bezelStyle = .shadowlessSquare
        deleteButton.target = self
        deleteButton.action = #selector(deleteButtonClicked(_:))
        addSubview(deleteButton)
        
        progressBarView = NSProgressIndicator(frame: .zero)
        progressBarView.controlSize = .regular
        progressBarView.style = .bar
        progressBarView.isIndeterminate = false
        progressBarView.minValue = 0.0
        progressBarView.maxValue = 1.0
        progressBarView.doubleValue = 0.5
        
        addSubview(progressBarView)
        
        customLabel.alignment = .right
        customLabel.font = NSFont.systemFont(ofSize: 20)
        addSubview(customLabel)
    }
    
    @objc func addButtonClicked(_ sender: NSButton) {
        let openPanel = NSOpenPanel()
        openPanel.canChooseFiles = true
        openPanel.allowsMultipleSelection = false
        openPanel.canChooseDirectories = false
        openPanel.canCreateDirectories = false
        openPanel.title = "test"

        openPanel.beginSheetModal(for: self.window!) { [weak self] (response) in
            if response == .OK {
                if let url = openPanel.url {
                    self?.onAddItem?(url)
                }
            }
            openPanel.close()
        }
    }
    
    @objc func deleteButtonClicked(_ sender: NSButton) {
        onDeleteItem?()
    }
    
    override func resizeSubviews(withOldSize oldSize: NSSize) {
        super.resizeSubviews(withOldSize: oldSize)
        
        let selfSize = self.frame.size
        
        let addButtonFrame = CGRect(x: 0, y: 0, width: selfSize.height, height: selfSize.height)
        addButton.frame = addButtonFrame
        
        let deleteButtonX = addButtonFrame.maxX
        let deleteButtonFrame = CGRect(x: deleteButtonX, y: 0, width: selfSize.height, height: selfSize.height)
        deleteButton.frame = deleteButtonFrame
        
        let customLabelWidth: CGFloat = 75
        let customLabelX = selfSize.width - customLabelWidth
        let customLabelFrame = CGRect(x: customLabelX, y: 0, width: customLabelWidth, height: selfSize.height)
        customLabel.frame = customLabelFrame
        
        let progressBarViewX = deleteButtonFrame.maxX + selfSize.height
        let progressBarViewWidth = customLabelFrame.minX - progressBarViewX - selfSize.height
        let progressBarViewFrame = CGRect(x: progressBarViewX, y: 0, width: progressBarViewWidth, height: selfSize.height)
        progressBarView.frame = progressBarViewFrame
    }
}
