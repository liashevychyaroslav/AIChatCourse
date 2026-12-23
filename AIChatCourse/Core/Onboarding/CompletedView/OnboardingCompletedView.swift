//
//  OnboardingCompletedView.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 21..
//

import SwiftUI

struct OnboardingCompletedView: View {
    @Environment(AppState.self) private var appState
    @State private var isCompletingProfileSetup: Bool = false
    
    private var selectedColor: Color
    
    init(selectedColor: Color = .black) {
        self.selectedColor = selectedColor
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Setup complete")
                .font(.largeTitle)
                .fontWeight(.semibold)
                .foregroundStyle(selectedColor)
            
            Text("We've set up your profile and you're ready to start chatting")
                .font(.title)
                .fontWeight(.medium)
                .foregroundStyle(.secondary)
        }
        .frame(maxHeight: .infinity)
        .bottomBar {
            ctaButton
        }
        .padding(24)
        .toolbar(.hidden, for: .navigationBar)
    }
    
    func onFinishButtonPressed() {
        // other logic to complete onboarding
        Task {
            isCompletingProfileSetup = true
            try await Task.sleep(for: .seconds(3))
            isCompletingProfileSetup = false
            //try await saveUserProfile(color: selectedColor)
            appState.updateViewState(showTabBarView: true)
        }
    }
}

private extension OnboardingCompletedView {
    var ctaButton: some View {
        Button(action: onFinishButtonPressed) {
            ZStack {
                if isCompletingProfileSetup {
                    ProgressView()
                        .tint(.white)
                } else {
                    Text("Finish")
                }
            }
            .callToActionButton()
        }
        .disabled(isCompletingProfileSetup)
    }
}



#Preview {
    NavigationStack {
        OnboardingCompletedView()
            .environment(AppState())
    }
}
