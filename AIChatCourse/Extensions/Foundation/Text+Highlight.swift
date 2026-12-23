//
//  Text+Highlight.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 22..
//

import SwiftUI

extension Text {
    init(
        _ string: String,
        highlighting words: [String],
        color: Color = .accentColor
    ) {
        var attributed = AttributedString(string)

        for word in words {
            var searchStart = attributed.startIndex

            while let range = attributed[searchStart...].range(of: word, options: .caseInsensitive) {
                attributed[range].foregroundColor = color
                searchStart = range.upperBound
            }
        }

        self.init(attributed)
    }
}
