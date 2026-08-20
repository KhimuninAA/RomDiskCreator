//
//  DsDosHelper.swift
//  DsDos-RamDisk
//
//  Created by Алексей Химунин on 21.07.2026.
//

import Foundation

class DsDosHelper {
    static func parse(files: [URL]) -> DsDosRomData? {
        for file in files {
            if let data = self.parse(file: file) {
                return data
            }
        }
        return nil
    }
    
    static func parse(file: URL) -> DsDosRomData? {
        var files = [DsDosFileData]()
        if  let fileData = try? Data(contentsOf: file) {
            var index: Int = 0
            
            index += 0x800
            while index < fileData.count {
                if let dsdosFileData = parse(data: fileData, index: index) {
                    files.append(dsdosFileData)
                    index += Int(dsdosFileData.len) + 16
                } else {
                    break
                }
            }
            let boot = DsDosBootData()
            let data = DsDosRomData(boot: boot, files: files)
            return data
        }
        return nil
    }
    
    static func parse(data: Data, index: Int) -> DsDosFileData? {
        if data[index] == 0xFF {
            return nil
        }
        
        var name = ""
        for i in 0...7 {
            let uI = data[i + index] as uint8
            let unicodeScalar = UnicodeScalar(uI)
            name += String(unicodeScalar)
        }
        var len = uint16(data[10 + index])
        len += uint16(data[11 + index])<<8
        
        if (index + Int(len) + 16) < data.count {
            let inData = data.subdata(in: index..<(index + 16 + Int(len)))
            
            var info = ""
            var indexInfo = inData.count
            var tempChar = inData[indexInfo - 1] as uint8
            var spacePos = 0
            var tempPos = 0
            while tempChar < 0x80 {
                if tempChar == 0x20 {
                    spacePos = tempPos
                }
                //--
                info = String(UnicodeScalar(tempChar)) + info
                //--
                tempPos += 1
                indexInfo -= 1
                tempChar = inData[indexInfo - 1] as uint8
            }
            let subIndex = info.index(info.startIndex, offsetBy: info.count - spacePos)
            info = String(info[subIndex...])
            
            let fileData = DsDosFileData(name: name, len: len, start: 0, data: inData, info: info)
            return fileData
        } else {
            return nil
        }
    }
    
    static func saveInDownloads(fileName: String, data: Data) {
        if let downloadsDirectory = FileManager.default.urls(for: .downloadsDirectory, in: .userDomainMask).first {
            let outUrl = downloadsDirectory.appending(path: fileName)
            try? data.write(to: outUrl)
        }
    }
}
