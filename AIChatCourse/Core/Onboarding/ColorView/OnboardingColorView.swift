//
//  OnboardingColorView.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 22..
//

import SwiftUI

struct OnboardingColorView: View {
    @State private var selectedColor: Color?
    
    private let profileColors: [Color] = [.red, .green, .orange, .blue, .mint, .purple, .cyan, .teal, .indigo]
    
    var body: some View {
        ScrollView {
            colorGrid
                .padding(.horizontal, 24)
        }
        .safeAreaInset(
            edge: .bottom,
            alignment: .center,
            spacing: 16) {
                ZStack {
                    if let selectedColor {
                        ctaButton
                            .transition(AnyTransition.move(edge: .bottom))
                    }
                }
                .padding(24)
                .background(Color(uiColor: .systemBackground))
            }
            .animation(.smooth(duration: 0.5), value: selectedColor)
    }
}

private extension OnboardingColorView {
    //                            .overlay {
    //                                Circle()
    //                                    .strokeBorder(selectedColor == color ? .red : .clear, lineWidth: -8)
    //                            }
    
    var colorGrid: some View {
        LazyVGrid(
            columns: Array(repeating: GridItem(.flexible(), spacing: 16), count: 3),
            alignment: .center,
            spacing: 16,
            pinnedViews: [.sectionHeaders]
        ) {
            Section {
                ForEach(profileColors, id: \.self) { color in
                    Circle()
                        .fill(color)
                        .background {
                            Circle()
                                .fill(selectedColor == color ? .accent : .clear)
                                .padding(-5)
                        }
                        .onTapGesture {
                            selectedColor = color
                        }
                }
            } header: {
                Text("Select a profile color")
                    .font(.headline)
            }
        }
    }
    
    var ctaButton: some View {
        NavigationLink {
            OnboardingCompletedView()
        } label: {
            Text("Continue")
                .callToActionButton()
        }
    }
}

#Preview {
    NavigationStack {
        OnboardingColorView()
    }
}
