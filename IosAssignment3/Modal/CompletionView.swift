//
//  CompletionView.swift
//  IosAssignment3
//
//  Created by Kyle Burk on 2026-06-04.
//

import SwiftUI

// Displays a congratulatory screen when a user
// successfully submits a scavenger hunt item.
//
// This view can display two different messages:
// 1. Progress message if fewer than 10 items are found.
// 2. Completion message when all 10 items are found.
struct CompletionView: View {

    // Name of the item that was just found.
    let itemName: String

    // Total number of items completed so far.
    let completedCount: Int

    // Allows this view to dismiss itself when
    // the user taps the Continue button.
    @Environment(\.dismiss) private var dismiss

    var body: some View {

        VStack(spacing: 25) {

            // Trophy icon displayed at the top
            // to celebrate the user's achievement.
            Image(systemName: "trophy.fill")
                .font(.system(size: 80))
                .foregroundStyle(.yellow)

            // If the user has NOT completed all 10 items,
            // show a progress-based congratulations message.
            if completedCount < 10 {

                // Main heading.
                Text("Congratulations!")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                // Introduces the item that was found.
                Text("You found:")
                    .font(.headline)

                // Displays the specific item name.
                Text(itemName)
                    .font(.title2)
                    .fontWeight(.semibold)

                // Encourages the user to continue.
                Text("Good luck finding the next item!")
                    .multilineTextAlignment(.center)

                // Shows current progress.
                Text("Progress: \(completedCount) / 10")
                    .font(.headline)

            } else {

                // Special message shown after all
                // scavenger hunt items have been found.
                Text("Congratulations!")
                    .font(.largeTitle)
                    .fontWeight(.bold)

                // Celebration message.
                Text("🎉 You found all 10 items! 🎉")
                    .font(.title2)
                    .multilineTextAlignment(.center)

                // Displays the rewards earned for
                // completing the scavenger hunt.
                Text("""
                You have completed the scavenger hunt.
                
                You qualify for:
                • 20% Discount Code
                • Entry into the $5000 Grand Prize Draw
                """)
                .multilineTextAlignment(.center)

            }

            // Button used to close the completion screen.
            Button("Continue") {

                // Dismisses the sheet or full-screen view.
                dismiss()
            }
            .buttonStyle(.borderedProminent)

            // Pushes everything toward the top of the screen.
            Spacer()
        }

        // Adds padding around the entire layout.
        .padding()
    }
}

// Preview used by Xcode Canvas.
// Shows how the completion screen looks
// when 3 items have been found.
#Preview {

    CompletionView(
        itemName: "Main Street Books",
        completedCount: 3
    )
}
