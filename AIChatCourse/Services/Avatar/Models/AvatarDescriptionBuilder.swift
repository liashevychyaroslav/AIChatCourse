//
//  AvatarDescriptionBuilder.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 24..
//

import Foundation

struct AvatarDescriptionBuilder {
    private let characterOption: CharacterOption
    private let characterAction: CharacterAction
    private let characterLocation: CharacterLocation
    
    init(
        characterOption: CharacterOption,
        characterAction: CharacterAction,
        characterLocation: CharacterLocation
    ) {
        self.characterOption = characterOption
        self.characterAction = characterAction
        self.characterLocation = characterLocation
    }
    
    init(avatar: AvatarModel) {
        self.characterOption = avatar.characterOption ?? .default
        self.characterAction = avatar.characterAction ?? .default
        self.characterLocation = avatar.characterLocation ?? .default
    }
    
    var characterDescription: String {
        "\(characterOption.rawValue.withIndefiniteArticle(capitalized: true)) that is \(characterAction.rawValue) in the \(characterLocation.rawValue)"
    }
}
