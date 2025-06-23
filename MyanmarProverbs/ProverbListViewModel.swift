import Foundation

class ProverbListViewModel: ObservableObject {
    @Published var proverbs: [Proverb] = []
    let title: ProverbTitle
    
    init(title: ProverbTitle) {
        self.title = title
        loadProverbs()
    }
    
    private func loadProverbs() {
        if let data = ProverbsLoader.load() {
            self.proverbs = data.proverbs.filter { $0.titleId == title.id }
        }
    }
} 