//
//  OnboardingIntroView.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 22..
//

import SwiftUI

struct OnboardingIntroView: View {
    var body: some View {
        VStack {            
            Text("Make your own avatars and chat with them!\n\nHave real conversations with AI generated responses.",
                 highlighting: ["avatars", "real conversations"]
            )
            .font(.title3)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
                        
            NavigationLink {
                OnboardingColorView()
            } label: {
                Text("Get Continue")
                    .callToActionButton()
            }
        }
        .padding(24)
        .font(.title3)
        .toolbar(.hidden, for: .navigationBar)
    }
}

#Preview {
    NavigationStack {
        OnboardingIntroView()
    }
}
