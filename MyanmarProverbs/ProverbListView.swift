import SwiftUI

struct ProverbListView: View {
    @StateObject private var viewModel: ProverbListViewModel
    
    init(title: ProverbTitle) {
        _viewModel = StateObject(wrappedValue: ProverbListViewModel(title: title))
    }
    
    var body: some View {
        List(viewModel.proverbs) { proverb in
            NavigationLink(destination: Text(proverb.description)) { // Placeholder for detail view
                Text(proverb.name)
                    .font(.body)
                    .padding(.vertical, 8)
            }
        }
        .navigationTitle("\(viewModel.title.name) စကားပုံများ")
    }
}

#Preview {
    ProverbListView(title: ProverbTitle(id: 1, name: "က"))
} 