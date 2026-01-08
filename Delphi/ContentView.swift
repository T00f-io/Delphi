import SwiftUI

struct ContentView: View {
    @State private var folderPath: String = "No folder selected"
    @State private var games: [GameFile] = [] // Store the list of games here
    
    var body: some View {
        HStack {
            // LEFT SIDE: The Controls
            VStack(spacing: 20) {
                Image(systemName: "gamecontroller.fill")
                    .font(.system(size: 40))
                    .foregroundStyle(.blue)
                
                Button("Select ROM Folder") {
                    selectFolder()
                }
                
                Text("Found: \(games.count) games")
                    .font(.caption)
                    .foregroundStyle(.secondary)
                
                Spacer()
            }
            .padding()
            .frame(width: 150) // Fixed width sidebar
            
            // RIGHT SIDE: The List
            List(games) { game in
                HStack {
                    Image(systemName: "doc.text")
                    Text(game.displayName) // Was game.name
                }
            }
        }
        .frame(minWidth: 600, minHeight: 400)
        // This tells the app to load your save file the moment the window appears
        .onAppear {
            self.games = DataService.load()
        }
    }
    
    func selectFolder() {
        let panel = NSOpenPanel()
        panel.canChooseDirectories = true
        panel.canChooseFiles = false
        panel.allowsMultipleSelection = false
        
        if panel.runModal() == .OK {
            if let url = panel.url {
                self.folderPath = url.path
                
                // MAGIC MOMENT: Run the scanner!
                print("Scanning \(url.path)...")
                // 1. Scan the folder
                let newGames = ScannerService.scan(directory: url)
                                
                // 2. Update the screen
                self.games = newGames
                                
                // 3. Save to disk immediately
                DataService.save(self.games)
                print("Scan complete.")
            }
        }
    }
}

#Preview {
    ContentView()
}
