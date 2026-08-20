//
//  CreateOrDosRomDiskTabViewItem.swift
//  MacOS-CreateRamDisk-1
//
//  Created by Алексей Химунин on 19.09.2025.
//

import AppKit

class CreateOrDosRomDiskTabViewItem: NSTabViewItem {
    private var createOrDosRomDiskViewController = CreateOrDosRomDiskViewController()
    
    convenience override init() {
        let vc = NSViewController()
        self.init(viewController: vc)
        initView()
    }
    
    func initView() {
        self.viewController = createOrDosRomDiskViewController
        label = "Создать ROM диск"
    }
    
    func add(data: Data) {
        createOrDosRomDiskViewController.add(data: data)
    }
}
