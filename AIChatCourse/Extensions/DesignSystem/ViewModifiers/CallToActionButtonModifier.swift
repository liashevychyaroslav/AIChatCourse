//
//  CallToActionButtonModifier.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 24..
//

import SwiftUI

struct CallToActionButtonModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.headline)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 55)
            .background(.accent)
            .clipShape(.rect(cornerRadius: 16))
    }
}
