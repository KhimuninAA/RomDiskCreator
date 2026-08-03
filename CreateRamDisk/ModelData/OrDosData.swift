//
//  OrDosData.swift
//  MacOS-CreateRamDisk-1
//
//  Created by Алексей Химунин on 20.09.2025.
//

struct OrDosData {
    let osName: String
    let fileName: String
}

extension OrDosData {
    static func osList() -> [OrDosData] {
        var list = [OrDosData]()
        
        list.append(OrDosData(osName: "OrDos 2.4", fileName: "ordos24"))
        list.append(OrDosData(osName: "OrDos 4.03", fileName: "ORDOS403"))
        list.append(OrDosData(osName: "OrDos 4.16", fileName: "ordos416"))
        list.append(OrDosData(osName: "DsDos V3.96", fileName: "DSDOS_V3.96"))
        
        return list
    }
}

extension Array where Element == OrDosData {
    func names() -> [String] {
        var names = [String]()
        for item in self {
            names.append(item.osName)
        }
        return names
    }
}
