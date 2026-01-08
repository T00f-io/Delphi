//
//  DataService.swift
//  Delphi
//
//  Created by JC on 1/7/26.
//
import Foundation

class DataService {
    
    // 1. Where are we saving the file? (Documents/library.json)
    static private var fileURL: URL {
        let documents = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        return documents.appendingPathComponent("library.json")
    }
    
    // 2. Save the list
    static func save(_ games: [GameFile]) {
        do {
            let data = try JSONEncoder().encode(games)
            try data.write(to: fileURL)
            print("Saved \(games.count) games to \(fileURL.path)")
        } catch {
            print("Error saving: \(error)")
        }
    }
    
    // 3. Load the list
    static func load() -> [GameFile] {
        do {
            let data = try Data(contentsOf: fileURL)
            let games = try JSONDecoder().decode([GameFile].self, from: data)
            print("Loaded \(games.count) games from disk.")
            return games
        } catch {
            print("No saved library found (or error loading). Starting fresh.")
            return []
        }
    }
}
