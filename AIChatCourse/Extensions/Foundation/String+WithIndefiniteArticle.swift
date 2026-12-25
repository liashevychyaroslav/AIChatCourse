//
//  String+WithIndefiniteArticle.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 24..
//

import Foundation

extension String {
    func withIndefiniteArticle(capitalized: Bool = false) -> String {
        let startsWithVowel = first.map { "aeiou".contains($0.lowercased()) } ?? false
        let article = startsWithVowel ? "an" : "a"
        return "\(capitalized ? article.capitalized : article) \(self)"
    }
}

