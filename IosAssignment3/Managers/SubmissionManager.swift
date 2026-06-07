//
//  SubmissionManager.swift
//  IosAssignment3
//
//  Created by Kyle Burk on 2026-06-04.
//

import Foundation

// Handles submission-related tasks.
class SubmissionManager {

    // Processes the user's submission and returns
    // a confirmation message.
    func submitResults(
        name: String,
        itemsFound: Int
    ) -> String {

        return """
        Submission Successful!

        Participant: \(name)
        Items Found: \(itemsFound)
        """
    }
}
