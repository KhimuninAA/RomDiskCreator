//
//  DsDosFileData.swift
//  DsDos-RamDisk
//
//  Created by Алексей Химунин on 21.07.2026.
//

import Foundation

struct DsDosFileData {
    let name: String
    let len: uint16
    let start: uint16
    let data: Data
    let info: String
}

extension Array where Element == DsDosFileData {
    func find(index: Int) -> DsDosFileData? {
        if index >= 0 , index < self.count {
            let data = self[index]
            return data
        }
        return nil
    }
    
    func find(index: Int, collumn: String?) -> String? {
        if let collumn = collumn, index >= 0 , index < self.count {
            let data = self[index]
            switch collumn {
            case TableColumnList.name.rawValue:
                return data.name
            case TableColumnList.size.rawValue:
                return String(data.len)
            case TableColumnList.info.rawValue:
                return data.info
            default:
                return "?"
            }
        }
        return nil
    }
}
