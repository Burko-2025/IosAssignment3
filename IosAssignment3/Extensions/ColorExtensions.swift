//
//  ColorExtensions.swift
//  IosAssignment3
//
//  Created by Kyle Burk on 2026-06-12.
//

import SwiftUI

// Adds custom colors and color-related utilities
// used throughout the scavenger hunt app.
extension Color {
    
    // Collection of colors that can be used
    // when selecting a random color.
    static let colors: [Color] = [
        .red,
        .blue,
        .green,
        .yellow,
        .orange,
        .purple,
        .pink,
        .gray
    ]
    
    // Returns a random color from the colors array.
    // Falls back to black if the array is empty.
    static func random() -> Color {
        colors.randomElement() ?? .black
    }
    
    // Primary background color used
    // throughout the app.
    static let background = Color(.systemBlue)
    
    // Primary text color used
    // for labels and titles.
    static let text = Color(.systemGreen)
    
    // Color used for navigation bars,
    // toolbars, and accent elements.
    static let bar = Color(.systemGreen)
    
    // Subtle shadow color used to add
    // depth to cards and other views.
    static let shadow = Color.black.opacity(0.15)
}

