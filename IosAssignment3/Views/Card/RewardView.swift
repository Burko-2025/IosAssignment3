//
//  RewardView.swift
//  IosAssignment3
//
//  Created by Kyle Burk on 2026-06-04.
//

import SwiftUI

// Displays the user's current scavenger hunt progress
// and the reward they have earned based on the number
// of completed items.
struct RewardView: View {

    // Accesses the shared HuntStore object.
    // This provides the completed item count and
    // whether the user has submitted their results.
    @EnvironmentObject var huntStore: HuntStore

    var body: some View {

        VStack(spacing: 20) {
            

            // Section title.
            Text("Items Found")
                .font(.title)

            // Displays the number of completed items
            // out of the total 10 scavenger hunt items.
            Text("\(huntStore.completedCount)/10")
                .font(.largeTitle)
                
                
            

            // Calls RewardManager to determine which
            // reward message should be displayed.
            //
            // completedCount:
            // Number of items the user has found.
            //
            // hasSubmitted:
            // Indicates whether the user has officially
            // submitted their scavenger hunt results.
            Text(
                RewardManager.reward(
                    for: huntStore.completedCount,
                    submitted: huntStore.hasSubmitted
                )
            )

            // Centers longer reward messages.
            .multilineTextAlignment(.center)
            
        }
        
    }
    
}

// Preview used by Xcode Canvas.
// Supplies a HuntStore object so the view
// has access to sample scavenger hunt data.
#Preview {

    RewardView()
        .environmentObject(HuntStore())
}
