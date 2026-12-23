//
//  AppView.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 20..
//

import SwiftUI

// tabbar - signed in
// onboarding - signed out

struct AppView: View {
    @State private var appState: AppState
    
    init(appState: AppState = AppState()) {
        self.appState = appState
    }
    
    var body: some View {
        AppViewBuilder(
            showTabBar: appState.showTabBar,
            tabBarView: {
                TabBarView()
            },
            onboardingView: {
                OnboardingWelcomeView()
            }
        )
        .environment(appState)
    }
}

#Preview {
    AppView()
}
