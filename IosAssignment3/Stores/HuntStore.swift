//
//  HuntStore.swift
//  IosAssignment3
//
//  Created by Kyle Burk on 2026-06-04.
//

import Foundation
import SwiftUI

class HuntStore: ObservableObject {

    @Published var hasSubmitted = false
    @Published var items: [HuntItem] = []

    init() {
        loadItems()
    }

    // MARK: - Default Hunt Items

    private let defaultItems: [HuntItem] = [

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

    // MARK: - Save File Location

    private var saveURL: URL {

        FileManager.default.urls(
            for: .documentDirectory,
            in: .userDomainMask
        )[0]
        .appendingPathComponent("huntItems.json")
    }

    // MARK: - Progress

    var completedCount: Int {

        items.filter { $0.completed }.count
    }

    // MARK: - Complete Item

    func completeItem(_ item: HuntItem) {

        guard let index = items.firstIndex(where: {
            $0.id == item.id
        }) else {
            return
        }

        items[index].completed = true

        saveItems()
    }

    // MARK: - Submit Results

    func submitResults() {

        hasSubmitted = true

        resetHunt()
    }

    // MARK: - Reset Hunt

    func resetHunt() {

        for index in items.indices {

            items[index].completed = false
            items[index].imageName = nil
        }

        hasSubmitted = false

        saveItems()
    }

    // MARK: - Save JSON

    func saveItems() {

        do {

            let data = try JSONEncoder().encode(items)

            try data.write(to: saveURL)

            print("Items saved successfully.")

        } catch {

            print("Failed to save items:", error)
        }
    }

    // MARK: - Load JSON

    private func loadItems() {

        do {

            let data = try Data(contentsOf: saveURL)

            items = try JSONDecoder().decode(
                [HuntItem].self,
                from: data
            )

            print("Items loaded successfully.")

        } catch {

            print("No saved data found. Loading defaults.")

            items = defaultItems
        }
    }
}
