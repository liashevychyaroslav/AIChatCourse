//
//  HeroView.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 23..
//

import SwiftUI

struct HeroView: View {
    private var title: String?
    private var subtitle: String?
    private var imageName: String?
    
    init(
        title: String? = "This is some title",
        subtitle: String? = "This is some subtitle that will go here",
        imageName: String? = Constants.randomImage
    ) {
        self.title = title
        self.subtitle = subtitle
        self.imageName = imageName
    }
    
    var body: some View {
        image(imageName: imageName)
            .overlay(alignment: .bottomLeading) {
                VStack(alignment: .leading) {
                    if let title {
                        Text(title)
                            .font(.headline)
                    }
                    if let subtitle {
                        Text(subtitle)
                            .font(.subheadline)
                    }
                }
                .foregroundStyle(.white)
                .padding(16)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(
                    backgroundLinearGradient
                )
            }
            .clipShape(.rect(cornerRadius: 16))
    }
}

private extension HeroView {
    func image(imageName: String?) -> some View {
        ZStack {
            if let imageName {
                ImageLoaderView(urlString: imageName)
            } else {
                Rectangle()
                    .fill(.accent)
            }
        }
    }
    
    var backgroundLinearGradient: some View {
        LinearGradient(
            colors: [
                .black.opacity(0),
                .black.opacity(0.5)
            ],
            startPoint: .top,
            endPoint: .bottom
        )
    }
}

#Preview {
    ScrollView {
        VStack {
            HeroView()
                .frame(width: 300, height: 200)
            HeroView(imageName: nil)
                .frame(width: 300, height: 200)
            HeroView(title: nil)
                .frame(width: 300, height: 200)
            HeroView(subtitle: nil)
                .frame(width: 300, height: 200)
            HeroView()
                .frame(width: 200, height: 400)
        }
        .frame(maxWidth: .infinity)
    }
}
