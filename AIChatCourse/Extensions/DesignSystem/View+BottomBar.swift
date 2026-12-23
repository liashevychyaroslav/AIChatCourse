//
//  View+BottomBar.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 23..
//

import SwiftUI

extension View {
    @ViewBuilder
    func bottomBar(@ViewBuilder content: () -> some View) -> some View {
        if #available(iOS 26.0, *) {
            safeAreaBar(edge: .bottom, spacing: 16, content: content)
        } else {
            safeAreaInset(edge: .bottom, spacing: 16) {
                content()
                    .frame(maxWidth: .infinity)
                    .background(Color(uiColor: .systemBackground))
            }
        }
    }
}
