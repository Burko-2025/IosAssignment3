//
//  ClueListView.swift
//  IosAssignment3
//
//  Created by Kyle Burk on 2026-06-04.
//

import SwiftUI

// Displays a list of all scavenger hunt items.
// Users can tap an item to view its details.
struct ClueListView: View {

    // Provides access to the shared scavenger hunt data.
    @EnvironmentObject var huntStore: HuntStore

    var body: some View {

        NavigationStack {

            // Displays all hunt items in a scrollable list.
            List {

                // Creates a row for every item in the hunt.
                ForEach(huntStore.items) { item in

                    // Navigates to the detail screen when tapped.
                    NavigationLink {

                        ClueDetailView(item: item)

                    } label: {

                        HStack {

                            // Displays the business name and clue.
                            VStack(alignment: .leading) {

                                // Business name shown in a larger font.
                                Text(item.businessName)
                                    .font(.headline)

                                // Preview of the clue shown underneath.
                                Text(item.clue)
                                    .foregroundStyle(.secondary)
                            }

                            Spacer()

                            // If the item has been found,
                            // display a green checkmark.
                            if item.completed {

                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundStyle(.green)
                            }
                        }
                    }
                }
            }

            // Title shown at the top of the screen.
            .navigationTitle("Clues")
        }
    }
}

// Preview used by Xcode Canvas.
// Provides sample hunt data through HuntStore.
#Preview {

    ClueListView()
        .environmentObject(HuntStore())
}
