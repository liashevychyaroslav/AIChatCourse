//
//  ChatModel+Mocks.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 25..
//

import Foundation

extension ChatModel {
    static var mock: ChatModel {
        mocks[0]
    }
    
    static var mocks: [ChatModel] {
        let now = Date.now

        return [
            ChatModel(
                id: "mock_chat_1",
                userId: "user_1",
                avatarId: "avatar_1",
                dateCreated: now,
                dateModified: now
            ),
            ChatModel(
                id: "mock_chat_2",
                userId: "user_2",
                avatarId: "avatar_2",
                dateCreated: now.addingTimeInterval(hours: -3),
                dateModified: now.addingTimeInterval(minutes: -30)
            ),
            ChatModel(
                id: "mock_chat_3",
                userId: "user_3",
                avatarId: "avatar_3",
                dateCreated: now.addingTimeInterval(days: -2),
                dateModified: now.addingTimeInterval(days: -1)
            ),
            ChatModel(
                id: "mock_chat_4",
                userId: "user_4",
                avatarId: "avatar_4",
                dateCreated: now.addingTimeInterval(days: -10),
                dateModified: now.addingTimeInterval(days: -5)
            )
        ]
    }
}
