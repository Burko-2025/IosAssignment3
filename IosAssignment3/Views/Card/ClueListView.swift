//
//  ClueListView.swift
//  IosAssignment3
//
//  Created by Kyle Burk on 2026-06-04.
//

import SwiftUI

struct ClueListView: View {

    @EnvironmentObject var huntStore: HuntStore

    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {

        NavigationStack {

            ScrollView {

                LazyVGrid(
                    columns: columns,
                    spacing: 20
                ) {

                    ForEach(huntStore.items) { item in

                        NavigationLink {

                            ClueDetailView(item: item)

                        } label: {

                            CardThumbnailView(item: item)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding()
            }
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Scavenger Hunt")
                        .font(.title)
                        .fontWeight(.semibold)
                }
            }
            
        }
    }
}

#Preview {

    ClueListView()
        .environmentObject(HuntStore())
}
