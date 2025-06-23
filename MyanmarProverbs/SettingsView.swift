import SwiftUI

enum AppTheme: String, CaseIterable, Identifiable {
    case system, light, dark
    var id: String { rawValue }
    var displayName: String {
        switch self {
        case .system: return "System"
        case .light: return "Light"
        case .dark: return "Dark"
        }
    }
}

struct SettingsView: View {
    @AppStorage("appTheme") private var appTheme: String = AppTheme.system.rawValue
    
    var body: some View {
        Form {
            Section(header: Text("အပြင်အဆင် (Appearance)")) {
                Picker("Theme", selection: $appTheme) {
                    ForEach(AppTheme.allCases) { theme in
                        Text(theme.displayName).tag(theme.rawValue)
                    }
                }
                .pickerStyle(.segmented)
            }
            Section(header: Text("အက်ပ်အကြောင်း (About App)")) {
                HStack(spacing: 16) {
                    // Replace with your logo asset if available
                    Image(systemName: "book.fill")
                        .resizable()
                        .frame(width: 40, height: 40)
                        .foregroundColor(Color(hex: "#f0af4c"))
                    VStack(alignment: .leading) {
                        Text("မြန်မာစကားပုံများ")
                            .font(.headline)
                        Text("ဗားရှင်း: \(Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0")")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                Text("မြန်မာ့ပညာရပ်များကို အက္ခရာစဉ်အလိုက် ရှာဖွေဖတ်ရှုနိုင်သော app ဖြစ်ပါသည်။")
                    .font(.body)
            }
        }
        .navigationTitle("Settings")
    }
}

#Preview {
    SettingsView()
} 
