//
//  ChatRowCellView.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 25..
//

import SwiftUI

struct ChatRowCellView: View {
    private let imageName: String?
    private let headine: String?
    private let subheadline: String?
    private let hasNewChat: Bool
    
    
    init(
        imageName: String? = Constants.randomImage,
        headine: String? = "Alpha",
        subheadline: String? =  "This is the last message in the chat.",
        hasNewChat: Bool = true
    ) {
        self.imageName = imageName
        self.headine = headine
        self.subheadline = subheadline
        self.hasNewChat = hasNewChat
    }
    
    var body: some View {
        HStack(spacing: 8) {
            Group {
                if let imageName {
                    ImageLoaderView(urlString: imageName)
                } else {
                    Rectangle()
                        .fill(.secondary.opacity(0.5))
                }
            }
            .frame(width: 50, height: 50)
            .clipShape(.circle)
            
            VStack(alignment: .leading) {
                if let headine {
                    Text(headine)
                        .font(.headline)
                        
                }
                if let subheadline {
                    Text(subheadline)
                        .font(.subheadline)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            
            if hasNewChat {
                Text("NEW")
                    .font(.caption)
                    .foregroundStyle(.white)
                    .padding(8)
                    .background(.blue)
                    .clipShape(.rect(cornerRadius: 8))
                    .padding(8)
            }
        }
        .padding(.vertical, 12)
        .padding(.horizontal, 8)
        .background(Color(uiColor: .systemBackground))
    }
}

#Preview {
    List {
        Group {
            ChatRowCellView()
            ChatRowCellView(imageName: nil)
            ChatRowCellView(
                imageName: nil,
                subheadline: nil
            )
            ChatRowCellView(
                imageName: nil,
                subheadline: nil,
                hasNewChat: false
            )
        }
        .removeListRowFormatting()

    }
}
