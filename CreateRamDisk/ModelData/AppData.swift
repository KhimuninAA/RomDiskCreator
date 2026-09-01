//
//  AppData.swift
//  MacOS-CreateRamDisk-1
//
//  Created by Алексей Химунин on 20.09.2025.
//

import Foundation
import AppKit

struct AppData{
    let path: URL
    let name: String
    let size: Int
    var header: [uint8]
    let isBios: Bool
    var isStart: Bool
}

extension AppData {
    static func from(url: URL) -> AppData? {
        if let fileData = try? Data(contentsOf: url) {
            var name = ""
            for i in 0...7 {
                let uI = fileData[i] as uint8
                let unicodeScalar = UnicodeScalar(uI)
                name += String(unicodeScalar)
            }
            let size = fileData.count
            let isBios: Bool
            if name.trimmingCharacters(in: .whitespacesAndNewlines).lowercased() == "bios" {
                isBios = true
            } else {
                isBios = false
            }
            return AppData(path: url, name: name, size: size, header: [0],isBios: isBios, isStart: false)
        }
        return nil
    }
}

extension Array where Element == AppData {
    func isExist(item: AppData) -> Bool {
        return false
    }
    
    func getIsStartIndex() -> Int {
        var ret: Int = -1
        for app in self {
            if app.isStart {
                ret = self.firstIndex(where: { $0.path == app.path }) ?? -1
            }
        }
        return ret
    }
    
    func find(index: Int, collumn: String?) -> CreateOrDosRomDiskTableViewCellData? {
        var value: String? = nil
        var font: NSFont? = nil
        var color: NSColor? = nil
        var bgColor: NSColor? = nil
        if index >= 0 , index < self.count {
            let data = self[index]
            //Value
            if let collumn = collumn {
                if collumn == "Имя" {
                    value = data.name
                    if data.isBios {
                        color = NSColor.blue
                    }
                } else if collumn == "Размер" {
                    value = String(data.size)
                } else if collumn == "Start" {
                    if data.isStart == true {
                        value = "start ->"
                        color = NSColor.red
                        //let sysSyze = NSFont.systemFontSize
                        //font = NSFont.systemFont(ofSize: 0.6 * sysSyze)
                        font = NSFont.systemFont(ofSize: 13)
                    } else {
                        value = ""
                    }
                } else {
                    value = "???"
                }
            } else {
                value = data.name
            }
            //--
//            if data.isBios {
//                bgColor = NSColor.blue.withAlphaComponent(0.4)
//            }
        }
        let cellData = CreateOrDosRomDiskTableViewCellData(value: value, font: font, color: color, bgColor: bgColor)
        return cellData
    }
    
    mutating func move(from oldIndex: Int, to newIndex: Int) {
        // Ensure indices are valid
        guard oldIndex >= 0, oldIndex < self.count,
              newIndex >= 0, newIndex < self.count else {
            print("Invalid indices provided.")
            return
        }

        let elementToMove = self.remove(at: oldIndex)
        self.insert(elementToMove, at: newIndex)
    }
}

extension CGFloat {
    func rounded(toPlaces places: Int) -> CGFloat {
        let divisor = pow(10.0, CGFloat(places))
        return (self * divisor).rounded() / divisor
    }
}
