import SwiftUI

struct OnboardingView: View {
    let pages: [OnboardingPage] = [
        OnboardingPage(title: "Plan Your Fishing Trips", description: "Schedule your ice fishing adventures easily.", image: "calendar.badge.plus"),
        OnboardingPage(title: "Track Your Results", description: "Log successful and unsuccessful days.", image: "checkmark.circle"),
        OnboardingPage(title: "Learn from Past Days", description: "Analyze history to improve future trips.", image: "chart.bar")
    ]
    @State private var currentPage = 0
    @AppStorage("hasOnboarded") var hasOnboarded: Bool = false
    
    struct OnboardingPage {
        let title: String
        let description: String
        let image: String
    }
    
    var body: some View {
        ZStack {
            LinearGradient(gradient: Gradient(colors: [backgroundColor, Color.blue.opacity(0.3)]), startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            
            VStack(spacing: 40) {
                Text("Ice Fish Calendar")
                    .font(.system(size: 40, weight: .bold, design: .rounded))
                    .foregroundColor(accentColorMain)
                    .padding(.top, 60)
                
                TabView(selection: $currentPage) {
                    ForEach(pages.indices, id: \.self) { index in
                        VStack(spacing: 20) {
                            Image(systemName: pages[index].image)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 100)
                                .foregroundColor(accentColorMain)
                            
                            Text(pages[index].title)
                                .font(.title.bold())
                                .multilineTextAlignment(.center)
                            
                            Text(pages[index].description)
                                .font(.title3)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 40)
                            
                        }
                        .padding()
                        .tag(index)
                    }
                }
                .tabViewStyle(PageTabViewStyle())
                .indexViewStyle(.page(backgroundDisplayMode: .always))
                .frame(height: 400)
                
                if currentPage == pages.count - 1 {
                    Button("Get Started") {
                        hasOnboarded = true
                    }
                    .font(.headline.bold())
                    .padding(.horizontal, 40)
                    .padding(.vertical, 15)
                    .background(accentColorMain)
                    .foregroundColor(backgroundColor)
                    .clipShape(Capsule())
                    .shadow(color: accentColorMain.opacity(0.7), radius: 10)
                } else {
                    Spacer().frame(height: 50)
                }
                
                Spacer()
            }
            .foregroundColor(.white)
        }
    }
}

#Preview {
    OnboardingView()
}
