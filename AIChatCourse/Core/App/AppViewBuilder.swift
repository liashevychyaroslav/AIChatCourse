//
//  AppViewBuilder.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 20..
//

import SwiftUI

struct AppViewBuilder<TabBarView: View, OnboardingView: View>: View {
    var showTabBar: Bool
    
    @ViewBuilder var tabBarView: TabBarView
    @ViewBuilder var onboardingView: OnboardingView
    
    init(
        showTabBar: Bool = false,
        @ViewBuilder tabBarView: () -> TabBarView,
        @ViewBuilder onboardingView: () -> OnboardingView
    ) {
        self.showTabBar = showTabBar
        self.tabBarView = tabBarView()
        self.onboardingView = onboardingView()
    }
    
    var body: some View {
        ZStack {
            if showTabBar {
                tabBarView
                    .transition(.move(edge: .trailing))
            } else {
                onboardingView
                    .transition(.move(edge: .leading))
            }
        }
        .animation(.smooth, value: showTabBar)
    }
}
