//
//  ScannerService.swift
//  Delphi
//
//  Created by JC on 1/7/26.
//

import Foundation

class ScannerService {
    
    // This function takes a folder URL and returns a list of GameFiles
    static func scan(directory: URL) -> [GameFile] {
        var foundFiles: [GameFile] = []
        let fileManager = FileManager.default
        
        // This 'enumerator' is a built-in tool that recursively looks inside all subfolders
        if let enumerator = fileManager.enumerator(
            at: directory,
            includingPropertiesForKeys: [.isRegularFileKey],
            options: [.skipsHiddenFiles]
        ) {
            
            // Loop through every single file found
            for case let fileURL as URL in enumerator {
                let file = GameFile(url: fileURL, name: fileURL.lastPathComponent)
                
                // Only keep it if it matches our list of ROM extensions
                if file.isRom {
                    foundFiles.append(file)
                }
            }
        }
        return foundFiles
    }
}
