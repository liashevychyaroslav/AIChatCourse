//
//  OnboardingCompletedView.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 21..
//

import SwiftUI

struct OnboardingCompletedView: View {
    @Environment(AppState.self) private var appState
    
    var body: some View {
        VStack {
            Text("Onboarding completed")
                .frame(maxHeight: .infinity)
            
            Button(action: onFinishButtonPressed) {
                Text("Finish")
                    .callToActionButton()
            }
        }
        .padding(16)
    }
    
    func onFinishButtonPressed() {
        // other logic to complete onboarding
        appState.updateViewState(showTabBarView: true)
    }
}

#Preview {
    OnboardingCompletedView()
        .environment(AppState())
}
