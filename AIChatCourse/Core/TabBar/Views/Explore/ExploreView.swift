//
//  ExploreView.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 20..
//

import SwiftUI

struct ExploreView: View {
    @State private var avatars: [AvatarModel] = AvatarModel.mocks
    @State private var popularAvatars: [AvatarModel] = AvatarModel.mocks
    @State private var categories: [CharacterOption] = CharacterOption.allCases
    
    var body: some View {
        NavigationStack {
            List {
                featuredSection
                categoriesSection
                popularSection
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
                Button {
                    //
                } label: {
                    HeroCellView(
                        title: avatar.name,
                        subtitle: avatar.characterDescription,
                        imageName: avatar.profileImageName
                    )
                }
            }
            .removeListRowFormatting()
        } header: {
            Text("Featured")
        }
    }
    
    var categoriesSection: some View {
        Section {
            ScrollView(.horizontal) {
                LazyHStack(spacing: 12) {
                    ForEach(categories, id: \.self) { category in
                        Button {
                            //
                        } label: {
                            CategoryCellView(title: category.rawValue.capitalized)
                        }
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
    
    var popularSection: some View {
        Section {
            VStack(spacing: 4) {
                ForEach(popularAvatars, id: \.self) { avatar in
                    Button {
                        //
                    } label: {
                        CustomListCellView(
                            title: avatar.name,
                            description: avatar.characterDescription,
                            imageName: avatar.profileImageName
                        )
                    }
                    .buttonStyle(.highlight)
                }
            }
        } header: {
            Text("Popular")
        }
        .removeListRowFormatting()
    }
}

#Preview {
    ExploreView()
}
