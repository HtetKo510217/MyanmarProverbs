//
//  ContentView.swift
//  MyanmarProverbs
//
//  Created by htetko on 2025/6/23.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = AlphabetGridViewModel()
    let columns = [GridItem(.adaptive(minimum: 60))]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVGrid(columns: columns, spacing: 20) {
                    ForEach(viewModel.titles) { title in
                        NavigationLink(destination: ProverbListView(title: title)) {
                            Text(title.name)
                                .font(.title)
                                .frame(width: 60, height: 60)
                                .background(Color(.systemGray6))
                                .cornerRadius(12)
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("မြန်မာအက္ခရာများ")
        }
    }
}

#Preview {
    ContentView()
}
