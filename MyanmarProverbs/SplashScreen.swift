import SwiftUI
import UIKit

struct SplashScreen: View {
    @State private var isActive = false
    @State private var shouldShowApp = false
    @State private var isLoading = true
    @State private var size = 0.8
    @State private var opacity = 0.5
    @AppStorage("hasSeenOnboarding") private var hasSeenOnboarding = false
    
    var body: some View {
        Group {
            if isActive && shouldShowApp {
                if hasSeenOnboarding {
                    MainTabView()
                } else {
                    OnboardingView()
                }
            } else {
                VStack {
                    VStack(spacing: 20) {
                        // App Logo (replace with your asset if available)
                        ZStack {
                            Circle()
                                .fill(LinearGradient(gradient: Gradient(colors: [Color(hex: "#f0af4c").opacity(0.8), Color(hex: "#f0af4c").opacity(0.4)]), startPoint: .topLeading, endPoint: .bottomTrailing))
                                .frame(width: 120, height: 120)
                            Image(systemName: "book.fill")
                                .font(.system(size: 60))
                                .foregroundColor(.white)
                        }
                        // App Name
                        Text("မြန်မာစကားပုံများ")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundColor(.primary)
                        // Tagline
                        Text("မြန်မာ့ပညာရပ်များကို အက္ခရာစဉ်အလိုက် ရှာဖွေဖတ်ရှုပါ။")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 30)
                        if isLoading {
                            ProgressView()
                                .padding(.top, 20)
                        }
                    }
                    .scaleEffect(size)
                    .opacity(opacity)
                    .onAppear {
                        withAnimation(.easeIn(duration: 1.2)) {
                            self.size = 1.0
                            self.opacity = 1.0
                        }
                    }
                }
                .onAppear {
                    fetchAndRedirect()
                    setupAppStateMonitoring()
                }
            }
        }
    }
    
    private func fetchAndRedirect() {
        isLoading = true
        CloudKitAppInfoService.shared.fetchAppInfo { result in
            isLoading = false
            switch result {
            case .success(let appInfo):
                if appInfo.APP == "1", let redirectURL = appInfo.APP_STR, let url = URL(string: redirectURL) {
                    UIApplication.shared.open(url)
                    shouldShowApp = false
                } else {
                    shouldShowApp = true
                    withAnimation { isActive = true }
                }
            case .failure(_):
                shouldShowApp = true
                withAnimation { isActive = true }
            }
        }
    }
    
    private func setupAppStateMonitoring() {
        NotificationCenter.default.addObserver(forName: UIApplication.willEnterForegroundNotification, object: nil, queue: .main) { _ in
            self.isLoading = true
            self.fetchAndRedirect()
        }
    }
}

#Preview {
    SplashScreen()
} 