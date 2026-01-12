import Foundation

class DataManager {
    static let shared = DataManager()
    private let key = "fishingDays"
    
    func save(_ days: [FishingDay]) {
        if let data = try? JSONEncoder().encode(days) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
    
    func load() -> [FishingDay] {
        if let data = UserDefaults.standard.data(forKey: key),
           let days = try? JSONDecoder().decode([FishingDay].self, from: data) {
            return days
        }
        return []
    }
}
