//
//  ReadDsDosRomDiskTableView.swift
//  DsDos-RamDisk
//
//  Created by Алексей Химунин on 21.07.2026.
//

import AppKit

enum TableColumnList: String {
    case name = "columnName"
    case size = "columnSize"
    case info = "columnInfo"
}

class ReadDsDosRomDiskTableView: NSTableView {
    let columnName = columnBuilder(identifier: TableColumnList.name.rawValue, name: "Имя")
    let columnSize = columnBuilder(identifier: TableColumnList.size.rawValue, name: "Размер")
    
    let columnInfo = columnBuilder(identifier: TableColumnList.info.rawValue, name: "Инфо")
    
    private var _clickedRow: Int = -1
    override var clickedRow: Int {
        get { return _clickedRow }
        set { _clickedRow = newValue }
    }
    
    var onSaveRow: (( _ : Int) -> Void)?
    var onAddRow: (( _ : Int) -> Void)?
    
    private var tableMenu: NSMenu?
    private func buildMenu() {
        let infoMenuItem = NSMenuItem()
        infoMenuItem.title = "- Info -"
        
        let saveMenuItem = NSMenuItem()
        saveMenuItem.title = "Save"
        saveMenuItem.action = #selector(saveMenuClicked(_:))
        
        let addMenuItem = NSMenuItem()
        addMenuItem.title = "Add in RomDisk"
        addMenuItem.action = #selector(addMenuClicked(_:))
        
        let mainMenu = NSMenu()
        mainMenu.addItem(infoMenuItem)
        mainMenu.addItem(saveMenuItem)
        //mainMenu.addItem(addMenuItem)
        
        tableMenu = mainMenu
    }
    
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
        buildMenu()
        
        headerView = NSTableHeaderView(frame: NSRect.zero) // Show header
        usesAlternatingRowBackgroundColors = true // Подсветка четных трок
        
        columnName.width = 300
        addTableColumn(columnName)
        
        addTableColumn(columnSize)
        
        addTableColumn(columnInfo)
        
        if var headerViewFrame = headerView?.frame {
            headerViewFrame.size.height = 24
            self.headerView?.frame = headerViewFrame
        }
    }
    
    override func menu(for event: NSEvent) -> NSMenu? {
        let location: CGPoint = convert(event.locationInWindow, from: nil)
        clickedRow = row(at: location)
        if clickedRow >= 0 {
            return tableMenu
        } else {
            return nil
        }
    }
    
    @objc func saveMenuClicked(_ sender: NSMenuItem) {
        onSaveRow?(clickedRow)
    }
    
    @objc func addMenuClicked(_ sender: NSMenuItem) {
        onAddRow?(clickedRow)
    }
}

extension ReadDsDosRomDiskTableView {
    static func columnBuilder(identifier: String, name: String) -> NSTableColumn {
        let column = NSTableColumn(identifier: NSUserInterfaceItemIdentifier(identifier))
        column.headerCell.title = name
        column.headerCell.font = NSFont.systemFont(ofSize: 20)
        return column
    }
}
