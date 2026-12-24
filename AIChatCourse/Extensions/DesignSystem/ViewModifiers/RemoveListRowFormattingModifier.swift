//
//  RemoveListRowFormattingModifier.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 24..
//

import SwiftUI

struct RemoveListRowFormattingModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .listRowInsets(EdgeInsets(.zero))
            .listRowBackground(Color.clear)
    }
}
