//
//  CreateOrDosRomDiskTableView.swift
//  MacOS-CreateRamDisk-1
//
//  Created by Алексей Химунин on 19.09.2025.
//

import AppKit

class CreateOrDosRomDiskTableView: NSScrollView {
    var onAddFiles: (( _ : [URL]) -> Void)?
    var onChangeSrart: ((_: Int) -> Void)?
    
    private var createOrDosRomDiskSubTableView: CreateOrDosRomDiskSubTableView = CreateOrDosRomDiskSubTableView(frame: .zero)
    override init(frame frameRect: NSRect) {
        super.init(frame: frameRect)
        initView()
    }
    
    required init?(coder: NSCoder) {
        super.init(coder: coder)
        initView()
    }
    
    private func initView(){
        registerForDraggedTypes([.fileURL])
        wantsLayer = true
        self.documentView = createOrDosRomDiskSubTableView
        self.hasVerticalScroller = true
        createOrDosRomDiskSubTableView.onChangeSrart = { [weak self] (row) in
            self?.onChangeSrart?(row)
        }
    }
    
    func reloadData() {
        createOrDosRomDiskSubTableView.reloadData()
    }
    
    var dataSource: NSTableViewDataSource? {
        didSet{
            createOrDosRomDiskSubTableView.dataSource = dataSource
        }
    }
    
    var delegate: NSTableViewDelegate? {
        didSet{
            createOrDosRomDiskSubTableView.delegate = delegate
        }
    }
    
    override func resizeSubviews(withOldSize oldSize: NSSize) {
        super.resizeSubviews(withOldSize: oldSize)
    }

    override func draggingEntered(_ sender: NSDraggingInfo) -> NSDragOperation {
        if sender.draggingPasteboard.canReadObject(forClasses: [NSURL.self]) {
            return .copy // Or .link, .move, etc., depending on desired operation
        }
        return []
    }
    
    override func performDragOperation(_ sender: NSDraggingInfo) -> Bool {
        guard let files = sender
            .draggingPasteboard
            .readObjects(forClasses: [NSURL.self])?
            .compactMap({ $0 as? URL })
        else { return false }
        
        onAddFiles?(files)
        
        return true
    }
    
    func update(type: OSType) {
        createOrDosRomDiskSubTableView.createTableColumns(osType: type)
    }
}

class CreateOrDosRomDiskSubTableView: NSTableView {
    fileprivate let columnIdentifierStart: String = "ColumnIdentifierStart"
    
    var onChangeSrart: ((_: Int) -> Void)?
    
    var dragDropType = NSPasteboard.PasteboardType(rawValue: "private.table-row")
    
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
        
        target = self
        action = #selector(rowClicked)
        
        //draggingDestinationFeedbackStyle = .regular
        //registerForDraggedTypes([.string])
        registerForDraggedTypes([dragDropType]) //dragDropType
        
        //layer?.backgroundColor = NSColor.gray.cgColor
        headerView = NSTableHeaderView(frame: NSRect.zero) // Show header
        //usesAlternatingRowBackgroundColors = true // Подсветка четных трок
        
        
        
        if var headerViewFrame = headerView?.frame {
            headerViewFrame.size.height = 24
            self.headerView?.frame = headerViewFrame
        }
    }
    
    @objc func rowClicked() {
        if clickedRow >= 0 {
            if tableColumns[clickedColumn].identifier.rawValue == columnIdentifierStart {
                let row = clickedRow
                onChangeSrart?(row)
            }
        }
    }
    
    func createTableColumns(osType: OSType) {
        while let column = tableColumns.last {
            self.removeTableColumn(column)
        }
        switch osType {
        case .OrDos:
            let column1 = createTableColumn(title: "Имя", identifier: "Column1Identifier", width: 300)
            addTableColumn(column1)
            let column2 = createTableColumn(title: "Размер", identifier: "Column2Identifier", width: nil)
            addTableColumn(column2)
        case .DsDos:
            let column0 = createTableColumn(title: "Start", identifier: columnIdentifierStart, width: 48)
            addTableColumn(column0)
            let column1 = createTableColumn(title: "Имя", identifier: "Column1Identifier", width: 300)
            addTableColumn(column1)
            let column2 = createTableColumn(title: "Размер", identifier: "Column2Identifier", width: nil)
            addTableColumn(column2)
        }
        reloadData()
    }
    
    private func createTableColumn(title: String, identifier: String, width: CGFloat?) -> NSTableColumn {
        let column = NSTableColumn(identifier: NSUserInterfaceItemIdentifier(identifier))
        column.headerCell.title = title
        column.headerCell.font = NSFont.systemFont(ofSize: NSFont.systemFontSize) //20
        if let width = width {
            column.width = width
        }
        return column
    }

}

class CreateOrDosRomDiskTableHeaderView: NSTableHeaderView {
    
}
