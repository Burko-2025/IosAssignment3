//
//  BottomToolbar.swift
//  IosAssignment3
//
//  Created by Kyle Burk on 2026-06-04.
//

import SwiftUI

// A custom toolbar displayed at the bottom of the screen.
// Allows users to navigate between the main sections
// of the scavenger hunt app.
struct BottomToolbar: View {

    // A binding to the currently selected screen.
    // When a toolbar button is tapped, this value
    // is updated and the parent view can switch screens.
    @Binding var selection: ToolbarSelection

    var body: some View {

        HStack {

            // Pushes the buttons apart evenly.
            Spacer()

            // Navigates to the Clues screen.
            Button {
                selection = .clues
            } label: {
                VStack {
                    Image(systemName: "list.bullet")
                    Text("Clues")
                }
            }

            Spacer()

            // Navigates to the Camera screen.
            Button {
                selection = .camera
            } label: {
                VStack {
                    Image(systemName: "camera")
                    Text("Camera")
                }
            }

            Spacer()

            // Navigates to the Rewards screen.
            Button {
                selection = .rewards
            } label: {
                VStack {
                    Image(systemName: "gift")
                    Text("Rewards")
                }
            }

            Spacer()

            // Navigates to the Submission screen.
            Button {
                selection = .submit
            } label: {
                VStack {
                    Image(systemName: "paperplane")
                    Text("Submit")
                }
            }

            Spacer()
        }

        // Adds spacing around the toolbar content.
        .padding()

        // Gives the toolbar a translucent background
        // that matches the iOS design style.
        .background(.ultraThinMaterial)
    }
}

// Preview used by Xcode Canvas.
// Shows the toolbar with the Clues tab selected.
#Preview {
    BottomToolbar(selection: .constant(.clues))
}
