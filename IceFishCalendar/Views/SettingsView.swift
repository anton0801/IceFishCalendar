import SwiftUI

struct SettingsView: View {
    @AppStorage("weekStart") var weekStart: Int = 1
    @AppStorage("units") var units: String = "metric"
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Calendar Format").font(.headline)) {
                    Picker("Week Start", selection: $weekStart) {
                        Text("Sunday").tag(1)
                        Text("Monday").tag(2)
                    }
                }
                
                Section(header: Text("Units").font(.headline)) {
                    Picker("Measurement Units", selection: $units) {
                        Text("Metric").tag("metric")
                        Text("Imperial").tag("imperial")
                    }
                }
                
                Section(header: Text("Data").font(.headline)) {
                    Button("Reset All Data") {
                        UserDefaults.standard.removeObject(forKey: "fishingDays")
                    }
                    .foregroundColor(failColor)
                }
                
//                Section(header: Text("Legal").font(.headline)) {
//                    Link("Privacy Policy", destination: URL(string: "https://example.com/privacy")!)
//                    Link("Terms of Service", destination: URL(string: "https://example.com/terms")!)
//                }
            }
            .background(cardColor.ignoresSafeArea())
            .scrollContentBackground(.hidden)
            .navigationTitle("Settings")
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}

#Preview {
    SettingsView()
}
