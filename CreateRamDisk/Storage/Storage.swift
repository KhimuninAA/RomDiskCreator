//
//  Storage.swift
//  MacOS-CreateRamDisk-1
//
//  Created by Алексей Химунин on 19.09.2025.
//

import Foundation

class Storage {
    private static func storage() -> UserDefaults {
        return UserDefaults.standard
    }
    
    static func save(createFolderPath: URL) {
        let storage = storage()
        storage.setValue(createFolderPath.absoluteString, forKey: "createFolderPath")
    }
    
    static func readCreateFolderPath() -> URL {
        let storage = storage()
        let createFolderPath = storage.string(forKey: "createFolderPath")
        if let createFolderPath = createFolderPath, let url = URL(string: createFolderPath) {
            return url
        }
        return URL.downloadsDirectory
    }

    static func save(windowFrame: CGRect) {
        let storage = storage()
        storage.setValue(windowFrame.minX, forKey: "windowFrameX")
        storage.setValue(windowFrame.minY, forKey: "windowFrameY")
        storage.setValue(windowFrame.width, forKey: "windowFrameW")
        storage.setValue(windowFrame.height, forKey: "windowFrameH")
    }

    static func readWindowFrame() -> CGRect {
        let storage = storage()
        let windowFrameX = storage.integer(forKey: "windowFrameX")
        let windowFrameY = storage.integer(forKey: "windowFrameY")
        let windowFrameW = storage.integer(forKey: "windowFrameW")
        let windowFrameH = storage.integer(forKey: "windowFrameH")
        let frame = CGRect(x: windowFrameX, y: windowFrameY, width: windowFrameW, height: windowFrameH)
        return frame
    }
    
    static func saveAccess(for url: URL) {
        do {
            // Начинаем использовать ресурс
            let gotAccess = url.startAccessingSecurityScopedResource()
            defer { if gotAccess { url.stopAccessingSecurityScopedResource() } }
            
            // Создаем bookmark // .securityScopeAllowOnlyReadWrite
            let bookmarkData = try url.bookmarkData(
                options: .withSecurityScope,
                includingResourceValuesForKeys: nil,
                relativeTo: nil
            )
            
            // Сохраняем Data в UserDefaults или куда-то еще
            UserDefaults.standard.set(bookmarkData, forKey: "SavedFolderBookmark")
        } catch {
            print("Ошибка сохранения букмарка: \(error)")
        }
    }
    
    static func restoreAccess() -> URL? {
        guard let data = UserDefaults.standard.data(forKey: "SavedFolderBookmark") else { return nil }
        
        var isStale = false
        do {
            let url = try URL(
                resolvingBookmarkData: data,
                options: .withSecurityScope,
                relativeTo: nil,
                bookmarkDataIsStale: &isStale
            )
            
            if isStale {
                // Закладка устарела, нужно обновить ее
                self.saveAccess(for: url)
            }
            
            if url.startAccessingSecurityScopedResource() {
                return url
            }
        } catch {
            print("Ошибка восстановления букмарка: \(error)")
        }
        return nil
    }
}
