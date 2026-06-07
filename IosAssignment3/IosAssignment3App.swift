//
//  IosAssignment3App.swift
//  IosAssignment3
//
//  Created by Kyle Burk on 2026-06-04.
//

import SwiftUI

@main
struct LocalScavangerHuntApp: App {

    @StateObject private var huntStore = HuntStore()

    var body: some Scene {

        WindowGroup {

            HomeView()
                .environmentObject(huntStore)
        }
    }
}
