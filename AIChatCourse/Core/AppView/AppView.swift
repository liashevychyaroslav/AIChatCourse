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
    @AppStorage("showTabbarView") var showTabBar: Bool = false
    
    var body: some View {
        AppViewBuilder(
            showTabBar: showTabBar,
            tabBarView: {
                Color.red.ignoresSafeArea()
                Text("Tabbar")
            },
            onboardingView: {
                Color.blue.ignoresSafeArea()
                Text("Onboarding")
            }
        )
    }
}

#Preview {
    AppView()
}
