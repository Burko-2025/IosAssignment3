//
//  CardThumbnailView.swift
//  IosAssignment3
//
//  Created by Kyle Burk on 2026-06-12.
//
import SwiftUI

// Displays a thumbnail card representing a single
// scavenger hunt item in the grid view.
//
// The card shows the business name, an icon,
// and visual feedback when the item has been found.
struct CardThumbnailView: View {

    // The scavenger hunt item represented by
    // this thumbnail card.
    let item: HuntItem

    var body: some View {

        // Creates the rounded card background.
        RoundedRectangle(cornerRadius: 20)

            // Uses the app's custom background color.
            .fill(.background)

            // Displays a green shadow when the item
            // has been found. Otherwise displays
            // the default shadow color.
            .shadow(
                color: item.completed ? .green : .shadow,
                radius: 4
            )

            // Places the card contents on top of
            // the rounded rectangle.
            .overlay {

                VStack(spacing: 12) {

                    // Decorative scavenger hunt icon.
                    Image(systemName: "magnifyingglass.circle.fill")
                        .font(.system(size: 50))

                    // Displays the business name.
                    Text(item.businessName)

                    // If the item has been completed,
                    // display a green checkmark.
                    if item.completed {

                        Image(systemName: "checkmark.circle.fill")
                            .foregroundStyle(.green)
                    }
                }
            }

            // Sets the size of the thumbnail card.
            .frame(
                width: Settings.thumbnailSize.width,
                height: Settings.thumbnailSize.height
            )
    }
}

// Preview displayed in Xcode Canvas.
#Preview {

    CardThumbnailView(
        item: HuntItem(
            businessName: "Main Street Books",
            clue: "Find the bookstore on Main Street"
        )
    )
    .frame(
        width: Settings.thumbnailSize.width,
        height: Settings.thumbnailSize.height
    )
}
