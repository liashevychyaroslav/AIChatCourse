//
//  ProfileView.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 20..
//

import SwiftUI

struct ProfileView: View {
    @State private var showSettingsView: Bool
    
    init(showSettingsView: Bool = false) {
        self.showSettingsView = showSettingsView
    }
    
    var body: some View {
        NavigationStack {
            Text("Profile")
                .navigationTitle("Profile")
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        settingsButton
                    }
                }
        }
        .sheet(isPresented: $showSettingsView) {
            SettingsView()
        }
    }
}

// MARK: - Views

private extension ProfileView {
    var settingsButton: some View {
        Button(action: onSettingsButtonPressed) {
            Image(systemName: "gear")
        }
    }
}

// MARK: - Business logic

private extension ProfileView {
    func onSettingsButtonPressed() {
        showSettingsView = true
    }
}

#Preview {
    ProfileView()
}
