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

        NavigationStack {

            Form {

                Section("Participant") {

                    TextField(
                        "Name",
                        text: $name
                    )
                }

                Section("Items Found") {

                    ForEach(
                        huntStore.items.filter { $0.completed }
                    ) { item in

                        Text(item.businessName)
                    }
                }

                Section {

                    Button("Submit Results") {

                        let submissionManager =
                            SubmissionManager()

                        resultMessage =
                            submissionManager.submitResults(
                                name: name,
                                itemsFound:
                                    huntStore.completedCount
                            )

                        huntStore.submitResults()

                        showingResults = true
                    }
                    .disabled(name.isEmpty)
                }
            }
            .toolbar {

                ToolbarItem(
                    placement: .principal
                ) {

                    Text("Submission Form")
                        .font(.largeTitle)
                        .fontWeight(.semibold)
                }
            }
            .alert(
                "Results Submitted",
                isPresented: $showingResults
            ) {

                Button("OK") {

                    huntStore.resetHunt()

                    name = ""
                }

            } message: {

                Text(resultMessage)
            }
        }
    }
}

// Preview used by Xcode Canvas.
// Supplies a HuntStore object for testing.
#Preview {

    SubmissionView()
        .environmentObject(HuntStore())
}
