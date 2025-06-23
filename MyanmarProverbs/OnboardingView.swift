import SwiftUI

struct OnboardingView: View {
    @AppStorage("hasSeenOnboarding") private var hasSeenOnboarding = false
    
    var body: some View {
        VStack(spacing: 32) {
            Spacer()
            // Replace with your logo asset if available
            Image(systemName: "book.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 100, height: 100)
                .foregroundColor(.orange)
            
            Text("မြန်မာစကားပုံများ")
                .font(.largeTitle)
                .fontWeight(.bold)
                .multilineTextAlignment(.center)
            
            Text("မြန်မာ့ပညာရပ်များကို အက္ခရာစဉ်အလိုက် ရှာဖွေဖတ်ရှုပါ။")
                .font(.title3)
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)
            
            VStack(alignment: .leading, spacing: 8) {
                Label("အက္ခရာတစ်လုံးကို ရွေးပါ", systemImage: "rectangle.grid.2x2")
                Label("စကားပုံတစ်ခုကို ရွေးပါ", systemImage: "list.bullet")
                Label("အဓိပ္ပာယ်ဖတ်ရှုပါ", systemImage: "text.book.closed")
            }
            .font(.body)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal)
            
            Spacer()
            Button(action: {
                hasSeenOnboarding = true
            }) {
                Text("စတင်အသုံးပြုမည်")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.orange)
                    .cornerRadius(12)
            }
            .padding(.horizontal)
            Spacer(minLength: 24)
        }
        .padding()
    }
}

#Preview {
    OnboardingView()
} 