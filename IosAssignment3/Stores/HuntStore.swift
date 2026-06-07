//
//  HuntStore.swift
//  IosAssignment3
//
//  Created by Kyle Burk on 2026-06-04.
//

import Foundation

// Stores and manages all scavenger hunt data.
// Because it conforms to ObservableObject,
// SwiftUI views automatically update whenever
// a published property changes.
class HuntStore: ObservableObject {

    // Tracks whether the participant has
    // submitted their scavenger hunt results.
    @Published var hasSubmitted = false

    // The collection of scavenger hunt items.
    // Each item contains a business name,
    // clue, completion status, and optional photo.
    @Published var items: [HuntItem] = [

        HuntItem(
            businessName: "Main Street Books",
            clue: "Look for shelves filled with adventures, mysteries, and stories waiting to be discovered."
        ),

        HuntItem(
            businessName: "Silver Cinema",
            clue: "Find the place where giant screens, movie posters, and buttery popcorn bring stories to life."
        ),

        HuntItem(
            businessName: "Joe's Diner",
            clue: "The smell of burgers sizzling on the grill and fresh fries might lead you here."
        ),

        HuntItem(
            businessName: "City Coffee",
            clue: "Search for a cozy spot where people gather to enjoy hot drinks and morning conversations."
        ),

        HuntItem(
            businessName: "Happy Pets",
            clue: "Find the store where treats, toys, and supplies keep furry friends happy."
        ),

        HuntItem(
            businessName: "Downtown Bakery",
            clue: "Follow the scent of freshly baked bread, cookies, and sweet pastries."
        ),

        HuntItem(
            businessName: "The Toy Shop",
            clue: "Look for colorful aisles filled with games, puzzles, and toys for all ages."
        ),

        HuntItem(
            businessName: "Music World",
            clue: "Find the place where instruments, melodies, and rhythm come together."
        ),

        HuntItem(
            businessName: "Game Haven",
            clue: "Search for a gathering place where gamers compete, play, and explore new worlds."
        ),

        HuntItem(
            businessName: "Fashion Corner",
            clue: "Look for displays of stylish outfits, accessories, and the latest trends."
        )
    ]

    // Calculates how many hunt items have
    // been marked as completed.
    var completedCount: Int {

        items.filter { $0.completed }.count
    }

    // Marks a specific hunt item as completed.
    // The item is located by its unique ID.
    func completeItem(_ item: HuntItem) {

        guard let index = items.firstIndex(where: {
            $0.id == item.id
        }) else {
            return
        }

        items[index].completed = true
    }

    // Resets the scavenger hunt so the user
    // can start over after submitting results.
    func resetHunt() {

        for index in items.indices {

            items[index].completed = false
        }

        hasSubmitted = false
    }

    // Marks the hunt as submitted.
    // Used when the participant submits
    // their scavenger hunt results.
    func submitResults() {

        hasSubmitted = true
    }
}

