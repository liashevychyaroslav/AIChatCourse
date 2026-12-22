//
//  ImageLoaderView.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 21..
//

import SwiftUI
import SDWebImageSwiftUI

struct ImageLoaderView: View {
    private var urlString: String
    private var resizingMode: ContentMode
    
    init(
        urlString: String = Constants.randomImage,
        resizingMode: ContentMode = .fill
    ) {
        self.urlString = urlString
        self.resizingMode = resizingMode
    }
    var body: some View {
        Color.clear
            .overlay {
                WebImage(url: URL(string: urlString))
                    .resizable()
                    .indicator(.activity)
                    .aspectRatio(contentMode: resizingMode)
            }
            .clipped()
    }
}

#Preview {
    ImageLoaderView()
}
