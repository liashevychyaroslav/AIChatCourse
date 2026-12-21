//
//  SettingsView.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 21..
//

import SwiftUI

struct SettingsView: View {
    @Environment(\.dismiss) private var dimsmiss
    @Environment(AppState.self) private var appState
    
    var body: some View {
        NavigationStack {
            List {
                Button(action: onSignOutPressed) {
                    Text("Sign out")
                }
            }
            .navigationTitle("Settings")
        }
    }
    
    private func onSignOutPressed() {
        dimsmiss()
        
        Task {
            try? await Task.sleep(for: .seconds(0.5))
            appState.updateViewState(showTabBarView: false)
        }
    }
}

#Preview {
    SettingsView()
        .environment(AppState())
}
