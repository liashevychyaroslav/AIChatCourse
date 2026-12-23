//
//  WelcomeView.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 21..
//

import SwiftUI

struct OnboardingWelcomeView: View {
    @Environment(\.openURL) private var openURL
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 8) {
                ImageLoaderView()
                    .ignoresSafeArea()
                
                titleSection
                    .padding(.top, 24)
                
                VStack {
                    ctaButtons
                        .padding(16)
                    
                    policyLinks
                }
            }
        }
    }
}

// MARK: Views

private extension OnboardingWelcomeView {
    var titleSection: some View {
        VStack {
            Text("AI Chat 💬")
                .font(.largeTitle)
                .fontWeight(.semibold)
            
            Text("YouTube @SwiftfulThinking")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
    }
    
    var ctaButtons: some View {
        VStack(spacing: 8) {
            NavigationLink {
                OnboardingIntroView()
            } label: {
                Text("Get started")
                    .callToActionButton()
            }
            
            Button(action: onSignInButtonTapped) {
                Text("Already have an account? Sign in")
                    .underline()
                    .font(.body)
                    .foregroundStyle(.black)
            }
        }
    }
    
    var policyLinks: some View {
        HStack {
            Button(action: onTermsOfServiceButtonTapped) {
                Text("Terms of service")
            }
            
            Circle()
                .fill(.accent)
                .frame(width: 4, height: 4)
            
            Button(action: onPrivacyPolicyButtonTapped) {
                Text("Privacy policy")
            }
        }
        .foregroundStyle(.accent)
    }
}

// MARK: - Actions

private extension OnboardingWelcomeView {
    func onSignInButtonTapped() {
        
    }
    
    func onTermsOfServiceButtonTapped() {
        open(Constants.URL.termsOfService)
    }

    func onPrivacyPolicyButtonTapped() {
        open(Constants.URL.privacyPolicy)
    }
    
    func open(_ urlString: String) {
        guard let url = URL(string: urlString) else { return }

        if #available(iOS 26, *) {
            openURL(url, prefersInApp: true)
        } else {
            openURL(url)
        }
    }
}

#Preview {
    OnboardingWelcomeView()
}
