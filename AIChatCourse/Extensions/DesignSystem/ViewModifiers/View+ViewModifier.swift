//
//  View+ViewModifier.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 21..
//

import SwiftUI

extension View {
    func callToActionButton() -> some View {
        modifier(CallToActionButtonModifier())
    }
    
    func removeListRowFormatting() -> some View {
        modifier(RemoveListRowFormattingModifier())
    }
    
    func addingGradientBackgroundForText() -> some View {
        modifier(AddingGradientBackgroundForTextModifier())
    }
}
