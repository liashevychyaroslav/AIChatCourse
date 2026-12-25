//
//  PressableButtonStyle.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 25..
//

import SwiftUI

// MARK: - Values

struct PressEffect {
    var scale: CGFloat = 1
    var opacity: Double = 1
    var highlight: Color = .clear
    
    static let scaled = PressEffect(scale: 0.95)
    static let highlighted = PressEffect(highlight: .accentColor.opacity(0.4))
    static let dimmed = PressEffect(opacity: 0.7)
}

// MARK: - Style

struct PressableButtonStyle: ButtonStyle {
    let effect: PressEffect
    
    @Environment(\.isEnabled) private var isEnabled
    
    func makeBody(configuration: Configuration) -> some View {
        let isPressed = configuration.isPressed
        
        configuration.label
            .overlay {
                effect.highlight
                    .opacity(isPressed ? 1 : 0)
                    .allowsHitTesting(false)
            }
            .scaleEffect(isPressed ? effect.scale : 1)
            .opacity(isPressed ? effect.opacity : 1)
            .opacity(isEnabled ? 1 : 0.4)
            .animation(
                isPressed
                ? nil
                : .smooth(duration: 0.35),
                value: isPressed
            )
    }
}

// MARK: - Syntax

extension ButtonStyle where Self == PressableButtonStyle {
    static var pressable: Self { .init(effect: .scaled) }
    static var highlight: Self { .init(effect: .highlighted) }

    static func pressable(_ effect: PressEffect) -> Self {
        .init(effect: effect)
    }
}

// MARK: - Preview

#Preview("PressableButtonStyle") {
    VStack(spacing: 24) {
        Button { } label: {
            PreviewLabel(title: "Pressable")
        }
        .buttonStyle(.pressable)

        Button { } label: {
            PreviewLabel(title: "Highlight")
        }
        .buttonStyle(.highlight)

        Button { } label: {
            PreviewLabel(title: "Custom effect")
        }
        .buttonStyle(.pressable(PressEffect(scale: 0.9, opacity: 0.8)))

        Button { } label: {
            PreviewLabel(title: "Disabled")
        }
        .buttonStyle(.pressable)
        .disabled(true)
    }
    .padding()
}

private struct PreviewLabel: View {
    let title: String

    var body: some View {
        Text(title)
            .font(.headline)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding()
            .background(.indigo)
            .clipShape(.rect(cornerRadius: 12))
    }
}
