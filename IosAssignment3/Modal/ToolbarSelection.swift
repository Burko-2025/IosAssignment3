//
//  ToolbarSelection.swift
//  IosAssignment3
//
//  Created by Kyle Burk on 2026-06-04.
//

import Foundation

// An enum that represents the different screens
// the user can navigate to from the toolbar.
enum ToolbarSelection {

    // Opens the clue list screen where users
    // can view all scavenger hunt clues.
    case clues

    // Opens the camera screen where users can
    // take photos of items they have found.
    case camera

    // Opens the rewards screen where users can
    // view rewards they are eligible for or
    // have earned.
    case rewards

    // Opens the submission screen where users
    // can enter their name and submit their results.
    case submit
}
