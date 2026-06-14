//
//  HomeView.swift
//  IosAssignment3
//
//  Created by Kyle Burk on 2026-06-04.
//

import SwiftUI

// HomeView is the main screen of the app.
// It controls which screen is currently visible
// based on the selected toolbar button.
struct HomeView: View {
    
    // Stores the currently selected tab.
    // The app starts on the Clues screen.
    @State private var selection: ToolbarSelection = .clues
    @Environment(\.scenePhase)
    private var scenePhase
    
    @EnvironmentObject
    private var huntStore: HuntStore
    
    
    var body: some View {
        
        
        // Vertical layout containing:
        // 1. Main content area
        // 2. Bottom toolbar
        VStack(spacing: 0) {
            
            // Group allows us to apply modifiers
            // to all views produced by the switch statement.
            Group {
                
                // Determines which screen should be shown
                // based on the selected toolbar option.
                switch selection {
                    
                case .clues:
                    
                    // Displays the list of scavenger hunt clues.
                    ClueListView()
                    
                case .camera:
                    
                    // Displays the camera screen where
                    // users can mark items as found.
                    CameraView()
                    
                case .rewards:
                    
                    // Displays the rewards screen showing
                    // progress and earned rewards.
                    RewardView()
                    
                case .submit:
                    
                    // Displays the submission screen where
                    // users enter their name and submit results.
                    SubmissionView()
                }
            }
            
            // Allows the selected view to fill all
            // available space above the toolbar.
            .frame(
                maxWidth: .infinity,
                maxHeight: .infinity
            )
            
            // Displays the custom bottom navigation toolbar.
            // The toolbar can change the value of selection
            // through the binding.
            BottomToolbar(selection: $selection)
        }
        
        // Expands HomeView to fill the entire screen.
        .frame(
            maxWidth: .infinity,
            maxHeight: .infinity
        )
        .onChange(of: scenePhase) { _, newPhase in
            
            if newPhase == .inactive ||
                newPhase == .background {
                
                huntStore.saveItems()
            }
        }
    }
}

// Preview used by Xcode Canvas.
//
// A HuntStore is provided because several child views
// require access to the shared scavenger hunt data.
#Preview {

    HomeView()
        .environmentObject(HuntStore())
}
