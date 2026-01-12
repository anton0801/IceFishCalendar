import Foundation

struct FishingDay: Codable, Identifiable {
    let id = UUID()
    var date: Date
    var status: Status
    var note: String
    var fishType: String?
    var bait: String?
    var timeSpent: String?
    
    enum Status: String, Codable {
        case planned = "Planned"
        case successful = "Successful"
        case unsuccessful = "Unsuccessful"
    }
}
