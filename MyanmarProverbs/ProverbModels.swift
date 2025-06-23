import Foundation

struct ProverbTitle: Identifiable, Codable {
    let id: Int
    let name: String
    
    enum CodingKeys: String, CodingKey {
        case id = "TitleId"
        case name = "TitleName"
    }
}

struct Proverb: Identifiable, Codable {
    let id: Int
    let titleId: Int
    let name: String
    let description: String
    
    enum CodingKeys: String, CodingKey {
        case id = "ProverbId"
        case titleId = "TitleId"
        case name = "ProverbName"
        case description = "ProverbDesp"
    }
}

struct ProverbsData: Codable {
    let titles: [ProverbTitle]
    let proverbs: [Proverb]
    
    enum CodingKeys: String, CodingKey {
        case titles = "Tbl_MMProverbsTitle"
        case proverbs = "Tbl_MMProverbs"
    }
}

class ProverbsLoader {
    static func load() -> ProverbsData? {
        guard let url = Bundle.main.url(forResource: "MyanmarProverbs", withExtension: "json") else {
            print("JSON file not found")
            return nil
        }
        do {
            let data = try Data(contentsOf: url)
            let decoder = JSONDecoder()
            let proverbsData = try decoder.decode(ProverbsData.self, from: data)
            return proverbsData
        } catch {
            print("Failed to decode JSON: \(error)")
            return nil
        }
    }
} 