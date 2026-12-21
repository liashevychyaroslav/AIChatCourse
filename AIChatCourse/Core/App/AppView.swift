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
    //@State private var showTabBar: Bool = false
    @AppStorage("showTabbarView") var showTabBar: Bool = true
    
    var body: some View {
        AppViewBuilder(
            showTabBar: showTabBar,
            tabBarView: {
                TabBarView()
            },
            onboardingView: {
                WelcomeView()
            }
        )
    }
}

#Preview {
    AppView()
}
