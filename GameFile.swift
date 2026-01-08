//
//  GameFile.swift
//  Delphi
//
//  Created by JC on 1/7/26.
//
import Foundation

struct GameFile: Identifiable, Codable {
    var id = UUID()
    let url: URL
    let name: String
    
    // START OF NEW CODE
    // This is a "Computed Property". It calculates a value on the fly.
    var displayName: String {
        // 1. Remove the file extension (e.g., ".gba")
        var clean = url.deletingPathExtension().lastPathComponent
        
        // 2. Replace underscores and dots with spaces
        clean = clean.replacingOccurrences(of: "_", with: " ")
        clean = clean.replacingOccurrences(of: ".", with: " ")
        
        // 3. Remove things inside brackets [] or parentheses ()
        // This Regex looks for any text between ( ) or [ ] and deletes it
        if let regex = try? NSRegularExpression(pattern: "\\(.*?\\)|\\[.*?\\]", options: .caseInsensitive) {
            let range = NSRange(location: 0, length: clean.utf16.count)
            clean = regex.stringByReplacingMatches(in: clean, options: [], range: range, withTemplate: "")
        }
        
        // 4. Remove extra spaces created by the deletion
        // (e.g., "Mario   World" becomes "Mario World")
        let components = clean.components(separatedBy: .whitespacesAndNewlines)
        return components.filter { !$0.isEmpty }.joined(separator: " ")
    }
    // END OF NEW CODE
    
    var isRom: Bool {
        let knownExtensions = ["sfc", "smc", "nes", "gba", "iso", "z64", "n64", "gcm", "wbfs", "nds"]
        let ext = url.pathExtension.lowercased()
        return knownExtensions.contains(ext)
    }
}
