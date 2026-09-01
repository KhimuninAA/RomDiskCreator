//
//  OrDosData.swift
//  MacOS-CreateRamDisk-1
//
//  Created by Алексей Химунин on 20.09.2025.
//

enum OSType{
    case OrDos
    case DsDos
}

struct OrDosData {
    let osName: String
    let fileName: String
    let type: OSType
}

extension OrDosData {
    static func osList() -> [OrDosData] {
        var list = [OrDosData]()
        
        list.append(OrDosData(osName: "OrDos 2.4", fileName: "ordos24", type: .OrDos))
        list.append(OrDosData(osName: "OrDos 4.03", fileName: "ORDOS403", type: .OrDos))
        list.append(OrDosData(osName: "OrDos 4.16", fileName: "ordos416", type: .OrDos))
        list.append(OrDosData(osName: "DsDos V3.96", fileName: "DSDOS_V3.96", type: .DsDos))
        list.append(OrDosData(osName: "DsDos + EXT V3.96", fileName: "DsDos_EXT_V3.96", type: .DsDos))
        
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
