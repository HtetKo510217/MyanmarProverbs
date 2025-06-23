import Foundation

class AlphabetGridViewModel: ObservableObject {
    @Published var titles: [ProverbTitle] = []
    
    init() {
        loadTitles()
    }
    
    private func loadTitles() {
        if let data = ProverbsLoader.load() {
            self.titles = data.titles
        }
    }
} 