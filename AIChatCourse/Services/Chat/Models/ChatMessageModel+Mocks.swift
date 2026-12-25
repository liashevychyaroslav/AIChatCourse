//
//  ChatMessageModel+Mocks.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 25..
//
extension ChatMessageModel {
    static var mock: ChatMessageModel {
        mocks[0]
    }
    
    static let mocks: [ChatMessageModel] = [
        ChatMessageModel(
            id: "message_1",
            chatId: "chat_1",
            authorId: "user_1",
            content: "Hey! How are you?",
            seenByIds: ["user_2", "user_3"]
        ),
        ChatMessageModel(
            id: "message_2",
            chatId: "chat_1",
            authorId: "user_2",
            content: "I'm doing great, thanks! How about you?",
            seenByIds: ["user_1"]
        ),
        ChatMessageModel(
            id: "message_3",
            chatId: "chat_1",
            authorId: "user_1",
            content: "Pretty good! Just finished my work.",
            seenByIds: ["user_2"]
        ),
        ChatMessageModel(
            id: "message_4",
            chatId: "chat_1",
            authorId: "user_3",
            content: "Any plans for the weekend?",
            seenByIds: []
        ),
        ChatMessageModel(
            id: "message_5",
            chatId: "chat_1",
            authorId: "user_1",
            content: "We should grab some coffee on Saturday!",
            seenByIds: nil
        ),
        ChatMessageModel(
            id: "message_6",
            chatId: "chat_2",
            authorId: "user_2",
            content: "Hey! I've checked your project.",
            seenByIds: ["user_1"]
        ),
        ChatMessageModel(
            id: "message_7",
            chatId: "chat_2",
            authorId: "user_2",
            content: "I have a few suggestions for improvement.",
            seenByIds: nil
        )
    ]
}
