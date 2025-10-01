//
//  CreateOrDosRomDiskTableView.swift
//  MacOS-CreateRamDisk-1
//
//  Created by Алексей Химунин on 19.09.2025.
//

import AppKit

class CreateOrDosRomDiskTableView: NSScrollView {
    var onAddFiles: (( _ : [URL]) -> Void)?
    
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
        createOrDosRomDiskSubTableView.updateWidthCollumns()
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
}

class CreateOrDosRomDiskSubTableView: NSTableView {
    private var column1: NSTableColumn!
    private var column2: NSTableColumn!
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
        
        //draggingDestinationFeedbackStyle = .regular
        //registerForDraggedTypes([.string])
        registerForDraggedTypes([dragDropType]) //dragDropType
        
        //layer?.backgroundColor = NSColor.gray.cgColor
        headerView = NSTableHeaderView(frame: NSRect.zero) // Show header
        usesAlternatingRowBackgroundColors = true
        
        let column1 = NSTableColumn(identifier: NSUserInterfaceItemIdentifier("Column1Identifier"))
        //column1.title = "name"
        column1.headerCell.title = "Имя"
        column1.headerCell.font = NSFont.systemFont(ofSize: 20)
        column1.width = 300
        addTableColumn(column1)
        
        let column2 = NSTableColumn(identifier: NSUserInterfaceItemIdentifier("Column2Identifier"))
        //column2.title = "size"
        column2.headerCell.title = "Размер"
        column2.headerCell.font = NSFont.systemFont(ofSize: 20)
        addTableColumn(column2)
        

        
        if var headerViewFrame = headerView?.frame {
            headerViewFrame.size.height = 24
            self.headerView?.frame = headerViewFrame
        }
    }
    
    func updateWidthCollumns() {
//        let selfSize = self.bounds.size
//        
//        if tableColumns.count == 2 {
//            let sizeCollumnWidth = 0.25 * selfSize.width
//            //let nameCollumnWidth = selfSize.width - sizeCollumnWidth
//            
//            //tableColumns[0].width = nameCollumnWidth
//            tableColumns[1].width = sizeCollumnWidth
//            
//        }
    }

}

class CreateOrDosRomDiskTableHeaderView: NSTableHeaderView {
    
}
