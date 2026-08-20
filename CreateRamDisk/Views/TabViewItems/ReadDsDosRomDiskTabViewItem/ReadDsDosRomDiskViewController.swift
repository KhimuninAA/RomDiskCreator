//
//  ReadDsDosRomDiskViewController.swift
//  DsDos-RamDisk
//
//  Created by Алексей Химунин on 21.07.2026.
//

import AppKit

class ReadDsDosRomDiskViewController: NSViewController {
    private var readDsDosRomDiskView = ReadDsDosRomDiskView(frame: .zero)
    private var romData: DsDosRomData?
    
    var onAddData: ((_: Data) -> Void)?
    
    override func loadView() {
        readDsDosRomDiskView.scrollView.readDsDosRomDiskTableView.dataSource = self
        readDsDosRomDiskView.scrollView.readDsDosRomDiskTableView.delegate = self
        
        self.view = readDsDosRomDiskView
        readDsDosRomDiskView.scrollView.onAddFiles = { [weak self] (files) in
            let data = DsDosHelper.parse(files: files)
            self?.romData = data
            self?.reloadData()
        }
        readDsDosRomDiskView.scrollView.readDsDosRomDiskTableView.onSaveRow = { [weak self] (row) in
            self?.save(row: row)
        }
        readDsDosRomDiskView.scrollView.readDsDosRomDiskTableView.onAddRow = {
            [weak self] (row) in
            self?.add(row: row)
        }
    }
    
    private func reloadData() {
        readDsDosRomDiskView.scrollView.readDsDosRomDiskTableView.reloadData()
    }
    
    private func add(row: Int) {
        if let data = romData?.files.find(index: row) {
            onAddData?(data.data)
        }
    }
    
    private func save(row: Int) {
        if let data = romData?.files.find(index: row) {
            var name = data.name.trimmingCharacters(in: .whitespacesAndNewlines)
            name += ".bin"
            DsDosHelper.saveInDownloads(fileName: name, data: data.data)
        }
    }
}

extension ReadDsDosRomDiskViewController: NSTableViewDataSource, NSTableViewDelegate {
    func numberOfRows(in tableView: NSTableView) -> Int {
        return romData?.files.count ?? 0
    }
    
    func tableView(_ tableView: NSTableView, viewFor tableColumn: NSTableColumn?, row: Int) -> NSView? {
        let cellView = DsDosTableViewCell()
        
        cellView.stringValue = romData?.files.find(index: row, collumn: tableColumn?.identifier.rawValue) ?? ""
        
        return cellView
    }
    
    func tableView(_ tableView: NSTableView, heightOfRow row: Int) -> CGFloat {
        return 24
    }
}
