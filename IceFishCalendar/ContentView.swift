import SwiftUI

struct ContentView: View {
    @AppStorage("hasOnboarded") var hasOnboarded: Bool = false
    
    var body: some View {
        ZStack {
            if !hasOnboarded {
                OnboardingView()
            } else {
                TabView {
                    CalendarView()
                        .tabItem {
                            Label("Calendar", systemImage: "calendar")
                        }
                    
                    PlansView()
                        .tabItem {
                            Label("Plans", systemImage: "pencil.tip")
                        }
                    
                    HistoryView()
                        .tabItem {
                            Label("History", systemImage: "clock.arrow.circlepath")
                        }
                    
                    SettingsView()
                        .tabItem {
                            Label("Settings", systemImage: "gearshape")
                        }
                }
                .accentColor(accentColorMain)
            }
        }
        .preferredColorScheme(.dark)
    }
}

#Preview {
    ContentView()
}
