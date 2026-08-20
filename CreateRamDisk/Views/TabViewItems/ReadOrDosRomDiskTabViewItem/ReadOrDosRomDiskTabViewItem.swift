//
//  ReadOrDosRomDiskTabViewItem.swift
//  CreateRamDisk
//
//  Created by Алексей Химунин on 09.07.2026.
//

import AppKit

class ReadOrDosRomDiskTabViewItem: NSTabViewItem {
    private var readOrDosRomDiskViewController = ReadOrDosRomDiskViewController()
    
    convenience override init() {
        let vc = NSViewController()
        self.init(viewController: vc)
        initView()
    }
    
    func initView() {
        self.viewController = readOrDosRomDiskViewController
        label = "Разобрать OrDos диск"
    }
}
