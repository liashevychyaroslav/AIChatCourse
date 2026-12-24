//
//  ExploreView.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 20..
//

import SwiftUI

struct ExploreView: View {
    @State private var avatars: [AvatarModel] = AvatarModel.mocks
    @State private var categories: [CharacterOption] = CharacterOption.allCases
    
    var body: some View {
        NavigationStack {
            List {
                featuredSection
                categoriesSection
            }
            .navigationTitle("Explore")
        }
    }
}

// MARK: - Views

private extension ExploreView {
    var featuredSection: some View {
        Section {
            CarouselView(items: avatars) { avatar in
                HeroCellView(
                    title: avatar.name,
                    subtitle: avatar.characterDescription,
                    imageName: avatar.profileImageName
                )
            }
            .removeListRowFormatting()
        } header: {
            Text("Featured avatars")
        }
    }
    
    var categoriesSection: some View {
        Section {
            ScrollView(.horizontal) {
                LazyHStack(spacing: 12) {
                    ForEach(categories, id: \.self) { category in
                        CategoryCellView(title: category.rawValue.capitalized)
                    }
                }
            }
            .frame(height: 140)
            .scrollIndicators(.hidden)
            .scrollTargetLayout()
            .scrollTargetBehavior(.viewAligned)
        } header: {
            Text("Categories")
        }
        .removeListRowFormatting()
    }
}

#Preview {
    ExploreView()
}
