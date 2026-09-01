//
//  RamDisk.swift
//  MacOS-CreateRamDisk-1
//
//  Created by Алексей Химунин on 24.01.2024.
//

import Foundation

class RamDisk {
    static func createDisk(ordos: String, apps: [AppData]) {
        var data = Data()
        //Add OrDos
        if let ordosNameUrl = Bundle.main.url(forResource: ordos, withExtension: ""), let ordosNameData = try? Data(contentsOf: ordosNameUrl) {
            data.append(ordosNameData)
        }
        //DsDos vars
        var biosAddr: uint16? = nil
        let biosDeltaAddr: UInt16 = 0x0014
        //Add files
        for app in apps {
            if  let fileData = try? Data(contentsOf: app.path) {
                let start = data.count
                if app.isBios {
                    biosAddr = UInt16(start)
                }
                if let biosAddr = biosAddr, app.isStart == true {
                    let addr = UInt16(start)
                    data[Int(biosAddr + biosDeltaAddr + 0)] = UInt8(addr & 0x00FF)
                    data[Int(biosAddr + biosDeltaAddr + 1)] = UInt8((addr & 0xFF00)>>8)
                }
                let fileLen = fileData.count - 0x10
                let ost = fileLen % 16
                if ost != 0 {
                    print("ost")
                }
                data.append(fileData)
                data[start + 0x0A] = UInt8(fileLen&0xFF)
                data[start + 0x0B] = UInt8((fileLen>>8)&0xFF)
            }
        }
        //Finish
        for _ in 0...15 {
            data.append(0xFF)
        }
        //Out
        let path = Storage.readCreateFolderPath()
        let outUrl = path.appending(path: "RamDisk.BIN")
        
        do {
            if outUrl.isFileURL {
                if outUrl.startAccessingSecurityScopedResource() {
                    try FileManager.default.removeItem(at: outUrl)
                }
            }
            try data.write(to: outUrl)
        } catch {
        }
    }
    
    static func createDisk() {
        let ordosName = "ORDOS_BIN" //"ORDOS_BIN" //ordos24
        let listFileName = ["VC$","SOKO$","M128A$","DUMPED$"] //,"SOKO$","AS425$"
        var data = Data()
        //Add OrDos
        if let ordosNameUrl = Bundle.main.url(forResource: ordosName, withExtension: ""), let ordosNameData = try? Data(contentsOf: ordosNameUrl) {
            data.append(ordosNameData)
        }
        //Add files
        for fileName in listFileName {
            if let fileNameUrl = Bundle.main.url(forResource: fileName, withExtension: ""), let fileData = try? Data(contentsOf: fileNameUrl) {
                let start = data.count
                let fileLen = fileData.count - 0x10
                let ost = fileLen % 16
                if ost != 0 {
                    print("ost")
                }
                data.append(fileData)
                data[start + 0x0A] = UInt8(fileLen&0xFF)
                data[start + 0x0B] = UInt8((fileLen>>8)&0xFF)
            }
        }
        //Finish
        for _ in 0...15 {
            data.append(0)
        }
        //Out
        if let downloadsDirectory = FileManager.default.urls(for: .downloadsDirectory, in: .userDomainMask).first {
            let outUrl = downloadsDirectory.appending(path: "RamDisk.BIN")
            try? data.write(to: outUrl)
        }
    }
    
    static func createFile(data: Data, downloadsDir: URL, start: Int) -> Int {
        var nameData = Data()
        for i in start...start+7{
            if data[i] > 0x20 {
                nameData.append([data[i]], count: 1)
            }
        }
        let str = String(data: nameData, encoding: .ascii)
        print(str)
        
        let fromI = start// + 0x10
        //0A 0B
        var dAddress: uint16 = uint16(data[start + 0x0A]);
        dAddress += uint16(data[start + 0x0B])<<8;
        let toI = start + Int(dAddress + 0x10) - 1
        
        var progData = Data()
        for i in fromI...toI{
            progData.append([data[i]], count: 1)
        }
        if let str = str {
            let outUrl = downloadsDir.appending(path: str)
            try? progData.write(to: outUrl)
        }
        return Int(dAddress + 0x10)
    }
    
    static func listFiles(data: Data, downloadsDir: URL) {
        var start: Int = 0x800;
        while data.count > start {
            let dAddr = createFile(data: data, downloadsDir: downloadsDir, start: start)
            start += dAddr
        }
    }
    
    static func test() {
        if let url = Bundle.main.url(forResource: "romdisk2", withExtension: "BIN"), let downloadsDirectory = FileManager.default.urls(for: .downloadsDirectory, in: .userDomainMask).first {
            if let data = try? Data(contentsOf: url) {
//                for i in 0...10 {
//                    print(String(format:"%02X", data[i]))
//                }
                var ram = Data()
                
                for i in 0...0x7ff{
                    ram.append([data[i]], count: 1)
                }
                //let outUrl = downloadsDirectory.appending(path: "ORDOS.BIN")
                //try? ram.write(to: outUrl)
                
//                let start = 0x800;
//                var nameData = Data()
//                for i in start...start+7{
//                    nameData.append([data[i]], count: 1)
//                }
//                let str = String(data: nameData, encoding: .ascii)
//                print(str)
                listFiles(data: data, downloadsDir: downloadsDirectory)
                
            }
        }
    }
}
