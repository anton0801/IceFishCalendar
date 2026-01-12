import SwiftUI

struct HistoryView: View {
    @State private var filter: String = "All"
    @State private var sortByDate: Bool = true
    
    private var pastDays: [FishingDay] {
        var days = DataManager.shared.load()
            .filter { $0.date < Date() }
        if filter != "All" {
            days = days.filter { $0.status.rawValue == filter }
        }
        return days.sorted { sortByDate ? $0.date > $1.date : $0.status.rawValue < $1.status.rawValue }
    }
    
    var body: some View {
        NavigationView {
            VStack {
                Picker("Filter", selection: $filter) {
                    Text("All").tag("All")
                    Text("Successful").tag("Successful")
                    Text("Unsuccessful").tag("Unsuccessful")
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding()
                
                Toggle("Sort by Date (descending)", isOn: $sortByDate)
                    .font(.body)
                    .padding()
                
                List {
                    ForEach(pastDays) { day in
                        NavigationLink(destination: DayDetailsView(date: day.date)) {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(dateFormatter.string(from: day.date))
                                    .font(.headline)
                                Text(day.note.prefix(50) + (day.note.count > 50 ? "..." : ""))
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                                Text(day.status.rawValue)
                                    .font(.caption)
                                    .foregroundColor(day.status == .successful ? successColor : failColor)
                            }
                            .padding()
                            .background(cardColor)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                            .shadow(color: .black.opacity(0.2), radius: 3)
                        }
                    }
                }
                .listStyle(.plain)
            }
            .background(backgroundColor.ignoresSafeArea())
            .navigationTitle("History")
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}

#Preview {
    HistoryView()
}
