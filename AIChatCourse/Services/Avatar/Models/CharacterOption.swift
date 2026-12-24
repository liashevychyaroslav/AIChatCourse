//
//  CharacterOption.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 24..
//

import Foundation

enum CharacterOption: String, CaseIterable, Hashable {
    case man, woman, alien, dog, cat
    
    static var `default`: Self {
        .man
    }
}
