//
//  ClueDetailView.swift
//  IosAssignment3
//
//  Created by Kyle Burk on 2026-06-04.
//

import SwiftUI

// Displays detailed information about a single
// scavenger hunt item, including its clue and
// whether it has been found.
struct ClueDetailView: View {

    // The hunt item selected by the user.
    // This provides the business name, clue,
    // and completion status displayed on the screen.
    let item: HuntItem

    var body: some View {

        VStack(spacing: 20) {
            Image(systemName: "magnifyingglass.circle.fill")
                .font(.system(size: 50))
                .foregroundStyle(.blue)

            // Displays the business name as the main heading.
            Text(item.businessName)
                .font(.largeTitle)
                .fontWeight(.bold)

            // Displays the clue associated with the business.
            // Centered and padded for better readability.
            Text(item.clue)
                .font(.title3)
                .multilineTextAlignment(.center)
                .padding()

            // Separates the clue from the status section.
            Divider()

            HStack {

                Text("Status:")

                CompletionBadge(
                    completed: item.completed
                )
            }

            // Pushes all content toward the top of the screen.
            Spacer()
        }

        // Adds spacing around the contents.
        .padding()

        // Sets the title shown in the navigation bar.
        .navigationTitle("Clue Details")

        // Uses the smaller inline navigation title style.
        .navigationBarTitleDisplayMode(.inline)
    }
}

// Preview used by Xcode Canvas.
// Displays a sample clue detail screen.
#Preview {

    ClueDetailView(
        item: HuntItem(
            businessName: "Main Street Books",
            clue: "Look for shelves filled with adventures, mysteries, and stories waiting to be discovered."
        )
    )
}
