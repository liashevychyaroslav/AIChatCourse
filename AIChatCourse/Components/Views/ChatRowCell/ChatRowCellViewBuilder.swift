//
//  ChatRowCellViewBuilder.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 26..
//

import SwiftUI

struct ChatRowCellViewBuilder: View {
    var currentUserId: String? = ""
    var chat: ChatModel = .mock
    var getAvatar: () async -> AvatarModel?
    var getLastChatMesaage: () async -> ChatMessageModel?
        
    @State private var avatar: AvatarModel?
    @State private var lastChatMessage: ChatMessageModel?
    
    @State private var didLoadAvatar: Bool = false
    @State private var didLoadLastMessage: Bool = false
    
    private var isLoading: Bool {
        !(didLoadAvatar && didLoadLastMessage)
    }
    
    private var hasNewChat: Bool {
        guard let lastChatMessage, let currentUserId else { return false}
        return !lastChatMessage.hasBeenSeenBy(userId: currentUserId)
    }
    
    private var subheadline: String? {
        if isLoading {
            return "Loading subheadline"
        }
        
        if avatar == nil && lastChatMessage == nil {
            return "Error"
        }
        
        return lastChatMessage?.content
    }
    
    var body: some View {
        ChatRowCellView(
            imageName: avatar?.profileImageName,
            headine: isLoading ? "Loading headline" : avatar?.name,
            subheadline: subheadline,
            hasNewChat: hasNewChat
        )
        .redacted(reason: isLoading ? .placeholder : [])
        .task {
            avatar = await getAvatar()
            didLoadAvatar = true
        }
        .task {
            lastChatMessage = await getLastChatMesaage()
            didLoadLastMessage = true
        }
    }
}

#Preview {
    VStack {
        // better native SwiftUI approach
        ChatRowCellViewBuilder(
            chat: .mock,
            getAvatar: {
                try? await Task.sleep(for: .seconds(1))
                return .mock
            },
            getLastChatMesaage: {
                try? await Task.sleep(for: .seconds(2))
                return .mock
            }
        )
        
        ChatRowCellViewBuilder(
            chat: .mock,
            getAvatar: { () async -> AvatarModel? in
                try? await Task.sleep(for: .seconds(1))   // loading simulation
                return .mock
            },
            getLastChatMesaage: { () async -> ChatMessageModel? in
                try? await Task.sleep(for: .seconds(2))
                return .mock
            }
        )
        
        ChatRowCellViewBuilder(
            chat: .mock,
            getAvatar: {
                nil
            },
            getLastChatMesaage: {
                nil
            }
        )
    }
}
