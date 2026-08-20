//
//  TabsView.swift
//  MacOS-CreateRamDisk-1
//
//  Created by Алексей Химунин on 19.09.2025.
//

import AppKit

class TabsView: NSTabView {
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
        
        let createOrDosRomDiskTabViewItem = CreateOrDosRomDiskTabViewItem()
        addTabViewItem(createOrDosRomDiskTabViewItem)
        
        let readOrDosRomDiskTabViewItem = ReadOrDosRomDiskTabViewItem()
        addTabViewItem(readOrDosRomDiskTabViewItem)
        
        let readDsDosRomDiskTabViewItem = ReadDsDosRomDiskTabViewItem()
        addTabViewItem(readDsDosRomDiskTabViewItem)
        readDsDosRomDiskTabViewItem.onAddData = { (data) in
            createOrDosRomDiskTabViewItem.add(data: data)
        }
    }
}
