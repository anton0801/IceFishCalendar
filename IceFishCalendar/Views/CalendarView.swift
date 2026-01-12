import SwiftUI

struct CalendarView: View {
    @State private var currentMonth = Date()
    @AppStorage("weekStart") var weekStart: Int = 1
    
    private var calendar: Calendar = {
        var cal = Calendar.current
        cal.firstWeekday = UserDefaults.standard.integer(forKey: "weekStart")
        return cal
    }()
    
    private func daysInMonth(for date: Date) -> Int {
        calendar.range(of: .day, in: .month, for: date)?.count ?? 0
    }
    
    private func firstWeekday(for date: Date) -> Int {
        let components = calendar.dateComponents([.year, .month], from: date)
        let firstOfMonth = calendar.date(from: components)!
        return calendar.component(.weekday, from: firstOfMonth)
    }
    
    private func dateForDay(_ day: Int) -> Date {
        let components = calendar.dateComponents([.year, .month], from: currentMonth)
        return calendar.date(from: DateComponents(year: components.year, month: components.month, day: day))!
    }
    
    private func statusForDate(_ date: Date) -> FishingDay.Status? {
        DataManager.shared.load().first { calendar.isDate($0.date, equalTo: date, toGranularity: .day) }?.status
    }
    
    private func statusColor(_ status: FishingDay.Status) -> Color {
        switch status {
        case .planned: return .white
        case .successful: return successColor
        case .unsuccessful: return failColor
        }
    }
    
    var body: some View {
        NavigationView {
            ScrollView {
                HStack {
                    Button(action: { currentMonth = calendar.date(byAdding: .month, value: -1, to: currentMonth)! }) {
                        Image(systemName: "chevron.left")
                    }
                    Spacer()
                    Text(monthFormatter.string(from: currentMonth))
                        .font(.title)
                    Spacer()
                    Button(action: { currentMonth = calendar.date(byAdding: .month, value: 1, to: currentMonth)! }) {
                        Image(systemName: "chevron.right")
                    }
                }
                .padding()
                
                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 7), spacing: 20) {
                    ForEach(["S", "M", "T", "W", "T", "F", "S"], id: \.self) { weekday in
                        Text(weekday)
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                    }
                    
                    ForEach(0..<firstWeekday(for: currentMonth) - weekStart, id: \.self) { _ in
                        Text("")
                            .frame(maxWidth: .infinity)
                    }
                    
                    ForEach(1...daysInMonth(for: currentMonth), id: \.self) { day in
                        let dayDate = dateForDay(day)
                        let status = statusForDate(dayDate)
                        
                        NavigationLink(destination: DayDetailsView(date: dayDate)) {
                            VStack(spacing: 4) {
                                Text("\(day)")
                                    .font(.body)
                                    .foregroundColor(calendar.isDateInToday(dayDate) ? accentColorMain : Color.white)
                                
                                if let status = status {
                                    Circle()
                                        .fill(statusColor(status))
                                        .frame(width: 8, height: 8)
                                }
                            }
                            .frame(maxWidth: .infinity, minHeight: 50)
                            .background(cardColor)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                            .shadow(color: .black.opacity(0.2), radius: 3)
                        }
                    }
                }
                .padding()
            }
            .background(backgroundColor.ignoresSafeArea())
            .navigationBarHidden(true)
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}

#Preview {
    CalendarView()
}
