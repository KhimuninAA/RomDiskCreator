//
//  RomChipType.swift
//  MacOS-CreateRamDisk-1
//
//  Created by Алексей Химунин on 20.09.2025.
//

struct RomChipType {
    let name: String
    let size: Int
    let chipName: String
}

extension RomChipType {
    static func defaultList() -> [RomChipType] {
        //["32k", "64k", "128k", "256k", "512k", "1024k"]
        var list = [RomChipType]()
        
        list.append(RomChipType(name: "32k", size: 32 * 1024, chipName: "27C256"))
        list.append(RomChipType(name: "64k", size: 64 * 1024, chipName: "27C512"))
        list.append(RomChipType(name: "128k", size: 128 * 1024, chipName: "27C010"))
        list.append(RomChipType(name: "256k", size: 256 * 1024, chipName: "27C020"))
        list.append(RomChipType(name: "512k", size: 512 * 1024, chipName: "27C040"))
        list.append(RomChipType(name: "1024k", size: 1024 * 1024, chipName: "27C080"))
        
        return list
    }
}

extension Array where Element == RomChipType {
    func names() -> [String] {
        var names = [String]()
        for item in self {
            names.append(item.name)
        }
        return names
    }
}
