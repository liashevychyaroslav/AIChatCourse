//
//  CategoryCellView.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 24..
//

import SwiftUI

struct CategoryCellView: View {
    private let title: String
    private let imageName: String
    private let font: Font
    private let cornerRadius: CGFloat
    
    init(
        title: String,
        imageName: String = Constants.randomImage,
        font: Font = .title2,
        cornerRadius: CGFloat = 16
    ) {
        self.title = title
        self.imageName = imageName
        self.font = font
        self.cornerRadius = cornerRadius
    }
    
    var body: some View {
        ImageLoaderView()
            .aspectRatio(1, contentMode: .fit)
            .overlay(
                alignment: .bottomLeading) {
                    Text(title)
                        .font(font)
                        .fontWeight(.semibold)
                        .padding(16)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .addingGradientBackgroundForText()
                }
                .clipShape(.rect(cornerRadius: 16))
    }
}

#Preview {
    VStack {
        CategoryCellView(title: "Aliens")
            .frame(height: 150)
        CategoryCellView(title: "Aliens")
            .frame(height: 300)
    }
}
