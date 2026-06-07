//
//  RewardManager.swift
//  IosAssignment3
//
//  Created by Kyle Burk on 2026-06-04.
//

import Foundation

// Handles all reward-related logic for the scavenger hunt.
class RewardManager {

    // Determines the reward message based on:
    // - How many items have been found.
    // - Whether the user has officially submitted their results.
    static func reward(
        for count: Int,
        submitted: Bool
    ) -> String {

        // If results have NOT been submitted yet,
        // show what rewards the user is currently eligible for.
        if !submitted {

            // User found all 10 items.
            // Eligible for the highest reward.
            if count == 10 {
                return """
                You are eligible for a 20% discount
                and entry into the $5000 Grand Prize Draw.
                Submit your entries to finalize.
                """
            }

            // User found 7–9 items.
            // Eligible for a 20% discount.
            if count >= 7 {
                return """
                You are eligible for a 20% discount.
                Submit your entries to finalize.
                """
            }

            // User found 5–6 items.
            // Eligible for a 10% discount.
            if count >= 5 {
                return """
                You are eligible for a 10% discount.
                Submit your entries to finalize.
                """
            }

            // User has not found enough items yet.
            return """
            Find 5 items to become eligible for rewards.
            """
        }

        // Results HAVE been submitted.
        // Show the rewards the user has officially earned.

        // User found all 10 items.
        if count == 10 {
            return """
            🎉 Congratulations!

            You have found all 10 items.

            You have won a 20% discount and
            have been entered into the $5000 Grand Prize Draw!
            """
        }

        // User found 7–9 items.
        if count >= 7 {
            return """
            🎉 Congratulations!

            You have won a 20% discount!
            """
        }

        // User found 5–6 items.
        if count >= 5 {
            return """
            🎉 Congratulations!

            You have won a 10% discount!
            """
        }

        // User submitted results but did not qualify
        // for any rewards.
        return """
        Thank you for participating!
        """
    }
}
