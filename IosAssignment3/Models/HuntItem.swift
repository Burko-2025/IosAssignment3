//
//  HuntItem.swift
//  IosAssignment3
//
//  Created by Kyle Burk on 2026-06-04.
//
import SwiftUI

// Represents a single scavenger hunt item.
// Each item contains a business name, a clue,
// completion status, and an optional photo.
struct HuntItem: Identifiable, Codable {

    // Unique identifier used by SwiftUI lists
    // and for saving/loading data.
    let id: UUID

    // The name of the business or location
    // the participant is trying to find.
    let businessName: String

    // The clue shown to the participant
    // to help them locate the business.
    let clue: String

    // Tracks whether the participant has
    // successfully found this item.
    var completed: Bool = false

    // Stores the filename of the photo taken
    // as proof that the item was found.
    // Nil means no photo has been saved yet.
    var imageName: String? = nil
    

    // Creates a new scavenger hunt item.
    //
    // Parameters:
    // - id: A unique identifier. A new UUID is
    //       generated automatically if one is
    //       not provided.
    // - businessName: The name of the business.
    // - clue: The clue shown to the user.
    // - completed: Whether the item has been found.
    // - imageName: The filename of the associated photo.
    init(
        id: UUID = UUID(),
        businessName: String,
        clue: String,
        completed: Bool = false,
        imageName: String? = nil
    ) {

        self.id = id
        self.businessName = businessName
        self.clue = clue
        self.completed = completed
        self.imageName = imageName
    }
}
