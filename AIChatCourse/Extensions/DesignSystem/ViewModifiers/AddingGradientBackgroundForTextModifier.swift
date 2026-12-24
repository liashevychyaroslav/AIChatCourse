//
//  AddingGradientBackgroundForTextModifier.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 24..
//

import SwiftUI

struct AddingGradientBackgroundForTextModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(
                LinearGradient(
                    colors: [
                        .black.opacity(0),
                        .black.opacity(0.5)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
    }
}
