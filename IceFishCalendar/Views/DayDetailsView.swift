import SwiftUI

struct DayDetailsView: View {
    let date: Date
    @State private var status: FishingDay.Status
    @State private var note: String
    @State private var fishType: String
    @State private var bait: String
    @State private var timeSpent: String
    @State private var exists: Bool
    @Environment(\.presentationMode) var presentationMode
    
    init(date: Date) {
        self.date = date
        let days = DataManager.shared.load()
        if let day = days.first(where: { Calendar.current.isDate($0.date, equalTo: date, toGranularity: .day) }) {
            _status = State(initialValue: day.status)
            _note = State(initialValue: day.note)
            _fishType = State(initialValue: day.fishType ?? "")
            _bait = State(initialValue: day.bait ?? "")
            _timeSpent = State(initialValue: day.timeSpent ?? "")
            _exists = State(initialValue: true)
        } else {
            _status = State(initialValue: .planned)
            _note = State(initialValue: "")
            _fishType = State(initialValue: "")
            _bait = State(initialValue: "")
            _timeSpent = State(initialValue: "")
            _exists = State(initialValue: false)
        }
    }
    
    private func save() {
        var days = DataManager.shared.load()
        if let index = days.firstIndex(where: { Calendar.current.isDate($0.date, equalTo: date, toGranularity: .day) }) {
            days[index] = FishingDay(date: date, status: status, note: note, fishType: fishType.isEmpty ? nil : fishType, bait: bait.isEmpty ? nil : bait, timeSpent: timeSpent.isEmpty ? nil : timeSpent)
        } else {
            let newDay = FishingDay(date: date, status: status, note: note, fishType: fishType.isEmpty ? nil : fishType, bait: bait.isEmpty ? nil : bait, timeSpent: timeSpent.isEmpty ? nil : timeSpent)
            days.append(newDay)
        }
        DataManager.shared.save(days)
        presentationMode.wrappedValue.dismiss()
    }
    
    private func delete() {
        var days = DataManager.shared.load()
        days.removeAll { Calendar.current.isDate($0.date, equalTo: date, toGranularity: .day) }
        DataManager.shared.save(days)
        presentationMode.wrappedValue.dismiss()
    }
    
    var body: some View {
        Form {
            Section(header: Text("Status").font(.headline)) {
                Picker("Status", selection: $status) {
                    Text("Planned").tag(FishingDay.Status.planned)
                    Text("Successful").tag(FishingDay.Status.successful)
                    Text("Unsuccessful").tag(FishingDay.Status.unsuccessful)
                }
                .pickerStyle(SegmentedPickerStyle())
            }
            
            Section(header: Text("Note").font(.headline)) {
                TextEditor(text: $note)
                    .frame(minHeight: 100)
            }
            
            Section(header: Text("Optional Parameters").font(.headline)) {
                TextField("Fish Type", text: $fishType)
                TextField("Bait", text: $bait)
                TextField("Time Spent", text: $timeSpent)
            }
        }
        .navigationTitle(dateFormatter.string(from: date))
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Save") { save() }
                    .font(.body)
            }
            if exists {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Delete", role: .destructive) { delete() }
                        .font(.body)
                }
            }
        }
        .background(cardColor.ignoresSafeArea())
        .scrollContentBackground(.hidden)
        .foregroundColor(.white)
    }
}

