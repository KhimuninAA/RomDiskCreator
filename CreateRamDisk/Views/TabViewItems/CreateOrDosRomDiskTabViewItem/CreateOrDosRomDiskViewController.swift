//
//  CreateOrDosRomDiskViewController.swift
//  MacOS-CreateRamDisk-1
//
//  Created by Алексей Химунин on 19.09.2025.
//

import AppKit

class CreateOrDosRomDiskViewController: NSViewController{
    private var createOrDosRomDiskView = CreateOrDosRomDiskView(frame: .zero)
    
    override func viewDidLoad() {
        //self.view = createOrDosRomDiskView
    }
    
    override func loadView() {
        self.view = createOrDosRomDiskView
    }
    
    func add(data: Data) {
        createOrDosRomDiskView.add(data: data)
    }
}

class CreateOrDosRomDiskView: NSView {
    private var tableView: CreateOrDosRomDiskTableView!
    private var statusView: CreateOrDosRomDiskTableStatusView = CreateOrDosRomDiskTableStatusView(frame: .zero)
    
    private var ordosComboBox: NSComboBox = NSComboBox(frame: .zero)
    private var sizeComboBox: NSComboBox = NSComboBox(frame: .zero)
    private var buttonPath: NSButton = NSButton(frame: .zero)
    private var buttonRun: NSButton = NSButton(frame: .zero)
    
    private var apps: [AppData] = [AppData]()
    private let chipType: [RomChipType] = RomChipType.defaultList()
    private let osList: [OrDosData] = OrDosData.osList()
    private var chipTypeIndex: Int = 0
    private var ordosTypeIndex: Int = 0
    
    private var selectedRow: Int = -1
    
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
        
        tableView = CreateOrDosRomDiskTableView(frame: .zero)
        tableView.dataSource = self
        tableView.delegate = self
        addSubview(tableView)
        tableView.reloadData()
        tableView.onAddFiles = { [weak self] (files) in
            for file in files {
                if let data = AppData.from(url: file) {
                    if self?.apps.isExist(item: data) == false {
                        self?.apps.append(data)
                    }
                    self?.tableView.reloadData()
                }
            }
            self?.updateSizeData()
        }
        tableView.onChangeSrart = { [weak self] (row) in
            if let self = self {
                for i in 0..<(self.apps.count) {
                    if i == row {
                        self.apps[i].isStart = !self.apps[i].isStart
                    } else {
                        self.apps[i].isStart = false
                    }
                }
                self.tableView.reloadData()
            }
        }
        
        statusView.onDeleteItem = { [weak self] in
            if let selectedRow = self?.selectedRow , selectedRow >= 0 {
                self?.apps.remove(at: selectedRow)
                self?.selectedRow = -1;
                self?.tableView.reloadData()
                self?.updateSizeData()
            }
        }
        statusView.onAddItem = { [weak self] (url) in
            if let data = AppData.from(url: url) {
                if self?.apps.isExist(item: data) == false {
                    self?.apps.append(data)
                }
                self?.tableView.reloadData()
            }
            self?.updateSizeData()
        }
        addSubview(statusView)
        
        ordosComboBox.addItems(withObjectValues: osList.names())
        ordosComboBox.isEditable = false
        ordosComboBox.tag = 0
        ordosComboBox.delegate = self
        ordosComboBox.selectItem(at: ordosTypeIndex)
        addSubview(ordosComboBox)
        
        sizeComboBox.addItems(withObjectValues: chipType.names())
        sizeComboBox.isEditable = false
        sizeComboBox.tag = 1
        sizeComboBox.delegate = self
        sizeComboBox.selectItem(at: 0)
        addSubview(sizeComboBox)
        
        buttonPath.title = "Путь"
        buttonPath.stringValue = "Путь"
        buttonPath.target = self
        buttonPath.action = #selector(buttonPathClicked(_:))
        addSubview(buttonPath)
        
        buttonRun.title = "Собрать"
        buttonRun.stringValue = "Собрать"
        buttonRun.target = self
        buttonRun.action = #selector(buttonRunClicked(_:))
        addSubview(buttonRun)
        
        updateDeleteButton()
        updateTableByOsType()
    }
    
    @objc func buttonPathClicked(_ sender: NSButton) {
        let openPanel = NSOpenPanel()
        openPanel.canChooseFiles = false
        openPanel.canChooseDirectories = true
        openPanel.allowsMultipleSelection = false
        openPanel.prompt = "Select Folder"
        openPanel.message = "Choose a directory for your project (Command + Shift + G)"

        openPanel.directoryURL = Storage.readCreateFolderPath()
        
        openPanel.begin { response in
            if response == .OK, let selectedURL = openPanel.url {
                Storage.save(createFolderPath: selectedURL)
                Storage.saveAccess(for: selectedURL)
            } else {
            }
        }
    }
    
    @objc func buttonRunClicked(_ sender: NSButton) {
        let fileName = osList[ordosTypeIndex].fileName
        RamDisk.createDisk(ordos: fileName, apps: apps)
    }
    
    override func resizeSubviews(withOldSize oldSize: NSSize) {
        super.resizeSubviews(withOldSize: oldSize)
        
        let selfSize = self.frame.size

        let lrPaddingL: CGFloat = 16
        let tableViewWidth = selfSize.width - 2 * lrPaddingL
        
        let statusViewFrame = CGRect(x: lrPaddingL, y: lrPaddingL, width: tableViewWidth, height: 24)
        statusView.frame = statusViewFrame

        let tableViewHeight = selfSize.height - 2 * lrPaddingL - 48
        let tableViewY = statusViewFrame.maxY
        let tableViewFrame = CGRect(x: lrPaddingL, y: tableViewY, width: tableViewWidth, height: tableViewHeight)
        tableView.frame = tableViewFrame
        
        let comboBoxWidth: CGFloat = 140
        
        let ordosComboBoxY = tableViewFrame.maxY + 8 //+ lrPaddingL
        let ordosComboBoxFrame = CGRect(x: lrPaddingL, y: ordosComboBoxY, width: comboBoxWidth, height: 24)
        ordosComboBox.frame = ordosComboBoxFrame
        
        let sizeComboBoxX = ordosComboBoxFrame.maxX + lrPaddingL
        let sizeComboBoxFrame = CGRect(x: sizeComboBoxX, y: ordosComboBoxY, width: comboBoxWidth, height: 24)
        sizeComboBox.frame = sizeComboBoxFrame
        
        let buttonRunWidth: CGFloat = 150
        let buttonRunX = selfSize.width - lrPaddingL - buttonRunWidth
        let buttonRunFrame = CGRect(x: buttonRunX, y: ordosComboBoxY, width: buttonRunWidth, height: 24)
        buttonRun.frame = buttonRunFrame

        let buttonPathWidth: CGFloat = 80
        let buttonPathLeft = buttonRunFrame.minX - 8 - buttonPathWidth
        let buttonPathFrame = CGRect(x: buttonPathLeft, y: ordosComboBoxY, width: buttonPathWidth, height: 24)
        buttonPath.frame = buttonPathFrame
    }
    
    func updateSizeData() {
        let chip = chipType[chipTypeIndex]
        statusView.progressBarView.minValue = 0
        statusView.progressBarView.maxValue = Double(chip.size)
        
        var val: Int = 0x800
        for app in apps {
            val += app.size
        }
        
        let freeSize = chip.size - val
        var freeSizeK = CGFloat(freeSize) / CGFloat(1024)
        freeSizeK = freeSizeK.rounded(toPlaces: 1)
        statusView.customLabel.stringValue = "\(freeSizeK)k"
        
        if val > chip.size {
            buttonRun.isEnabled = false
            let myCustomColor = CIColor.red //: CIColor(red: 10, green: 10, blue: 10)
            if let colorMonochrome = CIFilter(name: "CIColorMonochrome", parameters: [kCIInputColorKey: myCustomColor]) {
                //statusView.progressBarView.contentFilters.append(colorMonochrome)
                statusView.progressBarView.contentFilters = [colorMonochrome]
            }
        } else {
            buttonRun.isEnabled = true
            let myCustomColor = CIColor(red: 0.26, green: 0.52, blue: 0.97, alpha: 1.0)
            //CIColor.blue //: CIColor(red: 10, green: 10, blue: 10)
            if let colorMonochrome = CIFilter(name: "CIColorMonochrome", parameters: [kCIInputColorKey: myCustomColor]) {
                //statusView.progressBarView.contentFilters.append(colorMonochrome)
                statusView.progressBarView.contentFilters = [colorMonochrome]
            }
        }
        
        statusView.progressBarView.doubleValue = Double(val)
    }
    
    func updateDeleteButton() {
        let deleteButtonIsEnabled: Bool
        if selectedRow >= 0 {
            deleteButtonIsEnabled = true
        } else {
            deleteButtonIsEnabled = false
        }
        
        statusView.deleteButton.isEnabled = deleteButtonIsEnabled
    }
    
    func add(data: Data) {
//        if self.apps.isExist(item: data) == false {
//            self.apps.append(data)
//        }
//        self.tableView.reloadData()
    }
}

extension CreateOrDosRomDiskView: NSTableViewDataSource, NSTableViewDelegate {
    func numberOfRows(in tableView: NSTableView) -> Int {
        return apps.count
    }
    
    func tableView(_ tableView: NSTableView, didAdd rowView: NSTableRowView, forRow row: Int) {
        let color = NSColor.red
        let startIndex = apps.getIsStartIndex()
        let type = osList[ordosTypeIndex].type
        
        if row % 2 == 0 {
            if (startIndex > 0 && startIndex <= row) || type == .OrDos {
                rowView.backgroundColor = NSColor.lightGray.withAlphaComponent(0.1)
            } else {
                rowView.backgroundColor = color.withAlphaComponent(0.1)
            }
        } else {
            if (startIndex > 0 && startIndex <= row) || type == .OrDos {
                rowView.backgroundColor = .clear
            } else {
                rowView.backgroundColor = color.withAlphaComponent(0.04)
            }
        }
    }
    
    func tableView(_ tableView: NSTableView, viewFor tableColumn: NSTableColumn?, row: Int) -> NSView? {
        let cellView = CreateOrDosRomDiskTableViewCell()
        cellView.data = apps.find(index: row, collumn: tableColumn?.title)
        return cellView
    }
    
    func tableView(_ tableView: NSTableView, heightOfRow row: Int) -> CGFloat {
        return 24
    }
    
    func tableView(_ tableView: NSTableView, validateDrop info: any NSDraggingInfo, proposedRow row: Int, proposedDropOperation dropOperation: NSTableView.DropOperation) -> NSDragOperation {
        if dropOperation == .above {
            return .move
        }
        return []
    }

    func tableView(_ tableView: NSTableView, acceptDrop info: any NSDraggingInfo, row: Int, dropOperation: NSTableView.DropOperation) -> Bool {
        
        let toIndexes = row
        var oldIndexes = [Int]()
        info.enumerateDraggingItems(options: [], for: tableView, classes: [NSPasteboardItem.self], searchOptions: [:]) { dragItem, aa, bb in
            if let tableView = tableView as? CreateOrDosRomDiskSubTableView {
                if let str = (dragItem.item as! NSPasteboardItem).string(forType: tableView.dragDropType), let index = Int(str) {
                    oldIndexes.append(index)
                }
            }
        }
        
        for oldIndex in oldIndexes {
            var newToIndexes = toIndexes
            if toIndexes > oldIndex {
                newToIndexes -= 1
            }
            apps.move(from: oldIndex, to: newToIndexes)
        }
        
        tableView.reloadData()
        updateSizeData()
        updateDeleteButton()
        
        return true
    }
    
    func tableView(_ tableView: NSTableView, pasteboardWriterForRow row: Int) -> NSPasteboardWriting? {
        let item = NSPasteboardItem()
        if let tableView = tableView as? CreateOrDosRomDiskSubTableView {
            item.setString(String(row), forType: tableView.dragDropType)
        }
        return item
    }
    
    func tableViewSelectionDidChange(_ notification: Notification) {
        if let table = notification.object as? NSTableView {
            selectedRow = table.selectedRow
            updateDeleteButton()
        }
    }
}

extension CreateOrDosRomDiskView: NSComboBoxDelegate {
    func updateTableByOsType() {
        let type = osList[ordosTypeIndex].type
        tableView.update(type: type)
    }
    
    func comboBoxSelectionDidChange(_ notification: Notification) {
        if let comboBox = notification.object as? NSComboBox {
            if comboBox == sizeComboBox {
                let index = comboBox.indexOfSelectedItem
                chipTypeIndex = index
            } else if comboBox == ordosComboBox {
                let index = comboBox.indexOfSelectedItem
                ordosTypeIndex = index
                updateTableByOsType()
            }
            updateSizeData()
        }
    }

//    func comboBoxSelectionIsChanging(_ notification: Notification) {
//        print(notification)
//    }
}
