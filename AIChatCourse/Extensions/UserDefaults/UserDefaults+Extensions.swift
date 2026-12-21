//
//  UserDefaults+Extensions.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 21..
//

import Foundation

extension UserDefaults {
    private struct Keys {
        static let showTabBarView = "showTabBarView"
    }
    
    static var showTabBarView: Bool {
        get { standard.bool(forKey: Keys.showTabBarView) }
        set { standard.set(newValue, forKey: Keys.showTabBarView) }
    }
}

