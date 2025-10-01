//
//  AppData.swift
//  MacOS-CreateRamDisk-1
//
//  Created by Алексей Химунин on 20.09.2025.
//

import Foundation

struct AppData{
    let path: URL
    let name: String
    let size: Int
    var header: [uint8]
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
            return AppData(path: url, name: name, size: size, header: [0])
        }
        return nil
    }
}

extension Array where Element == AppData {
    func isExist(item: AppData) -> Bool {
        return false
    }
    
    func find(index: Int, collumn: String?) -> String? {
        if index >= 0 , index < self.count {
            let data = self[index]
            if let collumn = collumn {
                if collumn == "Имя" {
                    return data.name
                } else if collumn == "Размер" {
                    return String(data.size)
                } else {
                    return "???"
                }
            } else {
                return data.name
            }
        }
        return nil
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
