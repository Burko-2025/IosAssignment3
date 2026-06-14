//
//  CompletionBadge.swift
//  IosAssignment3
//
//  Created by Kyle Burk on 2026-06-14.
//

import SwiftUI

// Displays a reusable status badge showing whether
// a scavenger hunt item has been found.
//
// This view can be used anywhere in the app instead
// of repeatedly writing the same completion logic.
struct CompletionBadge: View {

    // Determines which label, icon, and color
    // should be displayed.
    let completed: Bool

    var body: some View {

        // Creates a label containing text and an icon.
        //
        // If the item is completed:
        // - Displays "Found"
        // - Displays a filled checkmark circle
        //
        // If the item is not completed:
        // - Displays "Not Found"
        // - Displays an X circle
        Label(
            completed
            ? "Found"
            : "Not Found",
            systemImage:
                completed
                ? "checkmark.circle.fill"
                : "xmark.circle"
        )

        // Colors the badge based on completion status.
        //
        // Green indicates the item was found.
        // Red indicates the item has not been found.
        .foregroundStyle(
            completed
            ? .green
            : .red
        )
    }
}
