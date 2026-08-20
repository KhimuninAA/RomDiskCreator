//
//  ReadDsDosRomDiskTabViewItem.swift
//  DsDos-RamDisk
//
//  Created by Алексей Химунин on 21.07.2026.
//

import AppKit

class ReadDsDosRomDiskTabViewItem: NSTabViewItem {
    var onAddData: ((_: Data) -> Void)?
    
    private var readDsDosRomDiskViewController = ReadDsDosRomDiskViewController()
    
    convenience override init() {
        let vc = NSViewController()
        self.init(viewController: vc)
        initView()
    }
    
    func initView() {
        self.viewController = readDsDosRomDiskViewController
        label = "Разобрать DsDOS диск"
        readDsDosRomDiskViewController.onAddData = { [weak self] (data) in
            self?.onAddData?(data)
        }
    }
}
