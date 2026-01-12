import SwiftUI

struct PlansView: View {
    @State private var showingDatePicker = false
    @State private var showDayDetails = false
    @State private var selectedDate = Date()
    
    private var futurePlans: [FishingDay] {
        DataManager.shared.load()
            .filter { $0.date > Date() }
            .sorted { $0.date < $1.date }
    }
    
    var body: some View {
        NavigationView {
            VStack {
                if futurePlans.isEmpty {
                    Spacer()
                    
                    VStack(spacing: 20) {
                        Image(systemName: "plus.circle")
                            .resizable()
                            .scaledToFit()
                            .frame(height: 100)
                            .foregroundColor(accentColorMain)
                        Text("No Plans Yet")
                            .font(.title)
                        Text("Tap the + button to add a new plan.")
                            .font(.subheadline)
                            .multilineTextAlignment(.center)
                        
                        Spacer()
                        HStack {
                            Spacer()
                        }
                    }
                    .padding()
                } else {
                    List {
                        ForEach(futurePlans) { day in
                            NavigationLink(destination: DayDetailsView(date: day.date)) {
                                VStack(alignment: .leading, spacing: 4) {
                                    Text(dateFormatter.string(from: day.date))
                                        .font(.headline)
                                    Text(day.note.prefix(50) + (day.note.count > 50 ? "..." : ""))
                                        .font(.subheadline)
                                        .foregroundColor(.gray)
                                    Text("Expected: \(day.status.rawValue)")
                                        .font(.caption)
                                        .foregroundColor(accentColorMain)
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
                
                NavigationLink(destination: DayDetailsView(date: selectedDate), isActive: $showDayDetails) {
                    
                }
            }
            .background(backgroundColor.ignoresSafeArea())
            .navigationTitle("Plans")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingDatePicker = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingDatePicker) {
                VStack {
                    DatePicker("Select Date", selection: $selectedDate, in: Date()..., displayedComponents: .date)
                        .datePickerStyle(.graphical)
                        .padding()
                    
                    Button("Add Plan") {
                        showingDatePicker = false
                        showDayDetails = true
                    }
                    .font(.headline)
                    .padding()
                    .background(accentColorMain)
                    .foregroundColor(backgroundColor)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
                .presentationDetents([.medium])
            }
        }
    }
}

#Preview {
    PlansView()
}
