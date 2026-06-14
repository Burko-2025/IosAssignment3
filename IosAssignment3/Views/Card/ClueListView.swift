//
//  ClueListView.swift
//  IosAssignment3
//
//  Created by Kyle Burk on 2026-06-04.
//

import SwiftUI

// Displays all scavenger hunt items in a grid.
//
// Each item appears as a thumbnail card that
// navigates to a detailed clue screen when tapped.
struct ClueListView: View {

    // Accesses the shared HuntStore object.
    // Provides the list of scavenger hunt items.
    @EnvironmentObject var huntStore: HuntStore

    // Defines a two-column flexible grid layout.
    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {

        // Provides navigation between the clue list
        // and individual clue detail screens.
        NavigationStack {

            // Allows the grid to scroll if there are
            // more items than can fit on the screen.
            ScrollView {

                // Displays all hunt items in a grid.
                LazyVGrid(
                    columns: columns,
                    spacing: 20
                ) {

                    // Creates a thumbnail card for
                    // every scavenger hunt item.
                    ForEach(huntStore.items) { item in

                        // Navigates to the clue detail
                        // screen when a card is tapped.
                        NavigationLink {

                            ClueDetailView(item: item)

                        } label: {

                            CardThumbnailView(item: item)
                        }

                        // Removes the default blue
                        // NavigationLink styling.
                        .buttonStyle(.plain)
                    }
                }

                // Adds spacing around the grid.
                .padding()
            }

            // Displays a centered title in the
            // navigation bar.
            .toolbar {

                ToolbarItem(placement: .principal) {

                    Text("Scavenger Hunt")
                        .font(.title)
                        .fontWeight(.semibold)
                }
            }
        }
    }
}

// Preview used by Xcode Canvas.
//
// Provides a HuntStore so the grid has
// sample data to display.
#Preview {

    ClueListView()
        .environmentObject(HuntStore())
}
