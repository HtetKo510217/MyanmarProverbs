import SwiftUI

struct ProverbDetailView: View {
    let proverb: Proverb
    
    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            Text(proverb.name)
                .font(.title)
                .fontWeight(.bold)
                .multilineTextAlignment(.leading)
                .padding(.top)
            
            Text(proverb.description)
                .font(.body)
                .multilineTextAlignment(.leading)
            
            Spacer()
        }
        .padding()
        .navigationTitle("စကားပုံအသေးစိတ်")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    ProverbDetailView(proverb: Proverb(id: 1, titleId: 1, name: "က ချင်လျှက်လက်ကျိုး", description: "က ချင်သူသည် ကရခါနီးမှ လက်ကျိုးသဖြင့် မကလိုက်ရ ဖြစ်သကဲ့သို့ မိမိ အစွမ်းအစကို ပြမည် ဟု အားခဲထားသူသည် အစွမ်းအစကို ပြရခါနီးမှ အကြောင်းမညီညွတ်သောကြောင့် မပြလိုက်ရ ဖြစ်သည်။ (က ချင်လျက် လက်နာ - ဟူ၍လည်း အသုံး ရှိသည်။)"))
} 