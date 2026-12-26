//
//  ChatsView.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 20..
//

import SwiftUI

struct ChatsView: View {
    @State private var chats: [ChatModel] = ChatModel.mocks
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(
                    chats
                ) { chat in
                    Button {
                        //
                    } label: {
                        ChatRowCellViewBuilder(
                            currentUserId: nil, // TODO: - Add current user id
                            chat: chat) {
                                try? await Task.sleep(for: .seconds(1))
                                return .mock
                            } getLastChatMesaage: {
                                try? await Task.sleep(for: .seconds(1))
                                return .mock
                            }
                    }
                    .buttonStyle(.highlight)
                    .removeListRowFormatting()
                }
            }
            .navigationTitle(
                "Chats"
            )
        }
    }
}

#Preview {
    ChatsView()
}
