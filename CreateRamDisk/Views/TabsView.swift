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
        
        let firstViewController = NSViewController()
        firstViewController.view.wantsLayer = true
        //firstViewController.view.layer?.backgroundColor = NSColor.red.cgColor
        let firstTabViewItem = NSTabViewItem(viewController: firstViewController)
        firstTabViewItem.label = "Разобрать ROM диск"
        
        addTabViewItem(firstTabViewItem)
    }
}
