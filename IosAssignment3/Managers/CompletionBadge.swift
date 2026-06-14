//
//  CompletionBadge.swift
//  IosAssignment3
//
//  Created by Kyle Burk on 2026-06-14.
//

import SwiftUI

struct CompletionBadge: View {

    let completed: Bool

    var body: some View {

        Label(
            completed
            ? "Found"
            : "Not Found",
            systemImage:
                completed
                ? "checkmark.circle.fill"
                : "xmark.circle"
        )
        .foregroundStyle(
            completed
            ? .green
            : .red
        )
    }
}
