//
//  MyanmarProverbsApp.swift
//  MyanmarProverbs
//
//  Created by htetko on 2025/6/23.
//

import SwiftUI

@main
struct MyanmarProverbsApp: App {
    @AppStorage("hasSeenOnboarding") private var hasSeenOnboarding = false
    
    var body: some Scene {
        WindowGroup {
            if hasSeenOnboarding {
                ContentView()
            } else {
                OnboardingView()
            }
        }
    }
}
