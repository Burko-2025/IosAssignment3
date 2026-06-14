//
//  CameraView.swift
//  IosAssignment3
//
//  Created by Kyle Burk on 2026-06-04.
//

import SwiftUI

// Displays all scavenger hunt items and allows
// users to mark items as found.
struct CameraView: View {

    // Provides access to the shared scavenger hunt data.
    @EnvironmentObject var huntStore: HuntStore

    // Controls whether the completion screen is shown.
    @State private var showCompletionView = false

    // Stores the name of the item that was just completed.
    @State private var completedItemName = ""

    // Stores the item currently selected by the user.
    // Useful when presenting a photo requirement screen.
    @State private var selectedItem: HuntItem?

    // Controls whether the photo requirement screen is shown.
    @State private var showPhotoRequirement = false

    var body: some View {

        NavigationStack {

            // Displays all scavenger hunt items in a list.
            List {

                // Creates a row for every item in the hunt.
                ForEach(huntStore.items) { item in

                    HStack {

                        // Shows the business name and clue.
                        VStack(alignment: .leading) {

                            Text(item.businessName)
                                .font(.headline)

                            Text(item.clue)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }

                        Spacer()

                        // If the item has already been found,
                        // show a green checkmark.
                        if item.completed {

                            Image(systemName: "checkmark.circle.fill")
                                .foregroundStyle(.green)

                        } else {

                            // If the item has not been found,
                            // show a button allowing the user
                            // to mark it as found.
                            Button("Found") {

                                submitItem(item)
                            }
                            .buttonStyle(.borderedProminent)
                        }
                    }
                }
            }

            .toolbar {

                ToolbarItem(
                    placement: .principal
                ) {

                    Text("Camera")
                        .font(.largeTitle)
                        .fontWeight(.semibold)
                }
            }

            // Presents a completion screen when an item
            // has been successfully submitted.
            .sheet(isPresented: $showCompletionView) {

                CompletionView(
                    itemName: completedItemName,
                    completedCount: huntStore.completedCount
                )
            }
        }
    }

    // Marks an item as completed and displays
    // the completion screen.
    private func submitItem(_ item: HuntItem) {

        // Update the hunt data.
        huntStore.completeItem(item)

        // Save the item's name so it can be displayed
        // in the completion screen.
        completedItemName = item.businessName

        // Show the completion screen.
        showCompletionView = true
    }
}

#Preview {

    CameraView()
        .environmentObject(HuntStore())
}
