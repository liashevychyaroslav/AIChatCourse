//
//  CarouselView.swift
//  AIChatCourse
//
//  Created by Yaroslav Liashevych on 2026. 12. 24..
//

import SwiftUI

struct CarouselView<Item: Hashable, Content: View>: View {
    @State private var selection: Item?
    
    private let items: [Item]
    private let height: CGFloat
    private let content: (Item) -> Content
    
    init(
        items: [Item],
        height: CGFloat = 200,
        @ViewBuilder content: @escaping (Item) -> Content
    ) {
        self.items = items
        self.height = height
        self.content = content
    }
    
    var body: some View {
        VStack {
            pages
            indicators
        }
        .onAppear {
            updateSelectionIfNeeded()
        }
        .onChange(of: items) {
            updateSelectionIfNeeded()
        }
    }
}

// MARK: - Views

private extension CarouselView {
    var pages: some View {
        ScrollView(.horizontal) {
            LazyHStack(spacing: 0) {
                ForEach(items, id: \.self) { item in
                    content(item)
                        .scrollTransition(
                            .interactive.threshold(.visible(0.95)),
                            transition: { content, phase in
                                content
                                    .scaleEffect(phase.isIdentity ? 1 : 0.9)
                            }
                        )
                        .containerRelativeFrame(.horizontal, alignment: .center)
                }
            }
        }
        .frame(height: height)
        .scrollIndicators(.hidden)
        .scrollTargetLayout()
        .scrollTargetBehavior(.paging)
        .scrollPosition(id: $selection)
    }
    
    var indicators: some View {
        HStack(spacing: 8) {
            ForEach(items, id: \.self) { item in
                Circle()
                    .fill(item == selection ? .accent : .secondary.opacity(0.5))
                    .frame(width: 8, height: 8)
            }
        }
        .animation(.linear, value: selection)
    }
}

// MARK: - Actions

private extension CarouselView {
    func updateSelectionIfNeeded() {
        if selection == nil || selection == items.last {
            selection = items.first
        }
    }
}

#Preview {
    CarouselView(items: AvatarModel.mocks) { item in
        HeroCellView(
            title: item.name,
            subtitle: item.characterDescription,
            imageName: item.profileImageName
        )
    }
    .padding()
}
