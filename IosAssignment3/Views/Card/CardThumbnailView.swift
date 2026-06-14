//
//  CardThumbnailView.swift
//  IosAssignment3
//
//  Created by Kyle Burk on 2026-06-12.
//
import SwiftUI

struct CardThumbnailView: View {

    let item: HuntItem

    var body: some View {

        RoundedRectangle(cornerRadius: 20)
            .fill(.background)
            .shadow(
                color: item.completed ? .green : .shadow,
                radius: 4
            )
            .overlay {

                VStack(spacing: 12) {

                    Image(systemName: "magnifyingglass.circle.fill")
                        .font(.system(size: 50))

                    Text(item.businessName)

                    if item.completed {

                        Image(systemName: "checkmark.circle.fill")
                            .foregroundStyle(.green)
                    }
                }
            }
            .frame(
                width: Settings.thumbnailSize.width,
                height: Settings.thumbnailSize.height
            )
    }
}
#Preview {
    CardThumbnailView(
        item: HuntItem(
            businessName: "Main Street Books", clue: "Find the bookstore on Main Street"
        )
    )
    .frame(
        width: Settings.thumbnailSize.width,
        height: Settings.thumbnailSize.height
    )
}
