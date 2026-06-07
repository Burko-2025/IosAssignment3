//
//  SubmissionView.swift
//  IosAssignment3
//
//  Created by Kyle Burk on 2026-06-04.
//

import SwiftUI

// Displays the final submission screen where the user
// enters their name and submits their scavenger hunt results.
struct SubmissionView: View {

    // Accesses the shared HuntStore object.
    // This gives the view access to all hunt items,
    // completion status, and submission status.
    @EnvironmentObject var huntStore: HuntStore

    // Stores the participant's name entered
    // into the TextField.
    @State private var name = ""

    // Controls whether the results alert is shown.
    @State private var showingResults = false

    // Stores the message displayed inside the alert.
    @State private var resultMessage = ""

    var body: some View {

        Form {

            // Section for entering the participant's name.
            Section("Participant") {

                TextField(
                    "Name",
                    text: $name
                )
            }

            // Displays all scavenger hunt items
            // that have been successfully completed.
            Section("Items Found") {

                // Filters the items array so only
                // completed items appear in the list.
                ForEach(
                    huntStore.items.filter { $0.completed }
                ) { item in

                    // Displays the business name
                    // of each completed item.
                    Text(item.businessName)
                }
            }

            // Section containing the submit button.
            Section {

                Button("Submit Results") {

                    // Creates an instance of the
                    // SubmissionManager.
                    let submissionManager = SubmissionManager()

                    // Generates a submission summary
                    // and stores it in resultMessage.
                    resultMessage = submissionManager.submitResults(
                        name: name,
                        itemsFound: huntStore.completedCount
                    )

                    // Marks the scavenger hunt as submitted.
                    huntStore.submitResults()

                    // Displays the alert containing
                    // the submission results.
                    showingResults = true
                }

                // Prevents submission until the user
                // enters a name.
                .disabled(name.isEmpty)
            }
        }

        // Title displayed at the top of the screen.
        .navigationTitle("Submission")

        // Alert shown after results are submitted.
        .alert(
            "Results Submitted",
            isPresented: $showingResults
        ) {

            // Runs when the user taps OK.
            Button("OK") {

                // Resets the scavenger hunt so a new
                // participant can play again.
                huntStore.resetHunt()

                // Clears the participant name field.
                name = ""
            }

        } message: {

            // Displays the submission summary generated
            // by SubmissionManager.
            Text(resultMessage)
        }
    }
}

// Preview used by Xcode Canvas.
// Supplies a HuntStore object for testing.
#Preview {

    SubmissionView()
        .environmentObject(HuntStore())
}
