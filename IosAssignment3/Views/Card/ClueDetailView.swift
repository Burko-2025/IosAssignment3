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

                // Label describing the status information.
                Text("Status:")

                // If the item has been found,
                // display a green checkmark and "Found".
                if item.completed {

                    Label(
                        "Found",
                        systemImage: "checkmark.circle.fill"
                    )
                    .foregroundStyle(.green)

                } else {

                    // If the item has not been found,
                    // display a red X and "Not Found".
                    Label(
                        "Not Found",
                        systemImage: "xmark.circle"
                    )
                    .foregroundStyle(.red)
                }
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
            clue: "Where stories come alive."
        )
    )
}
