//
//  CustomListCellView.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 24..
//

import SwiftUI

struct CustomListCellView: View {
    private let title: String?
    private let description: String?
    private let imageName: String?
    
    init(
        title: String?,
        description: String?,
        imageName: String?
    ) {
        self.title = title
        self.description = description
        self.imageName = imageName
    }
    
    var body: some View {
        HStack(spacing: 8) {
            if let imageName {
                ImageLoaderView(urlString: imageName)
                    .aspectRatio(1, contentMode: .fit)
                    .clipShape(.rect(cornerRadius: 16))
                    .frame(height: 60)
            } else {
                RoundedRectangle(cornerRadius: 16)
                    .fill(.accent)
                    .frame(width: 60, height: 60)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                if let title {
                    Text(title)
                        .foregroundStyle(.black)
                        .fontWeight(.semibold)
                }
                if let description {
                    Text(description)
                        .foregroundStyle(.black)
                        .font(.subheadline)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(12)
        .padding(.vertical, 4)
        .background(Color(uiColor: .systemBackground))
    }
}

#Preview {
    VStack {
        CustomListCellView(
            title: "Alpha",
            description: "A alien that is smiling in the park",
            imageName: Constants.randomImage
        )
        CustomListCellView(
            title: "Alpha",
            description: "A alien that is smiling in the park",
            imageName: nil
        )
    }
}
