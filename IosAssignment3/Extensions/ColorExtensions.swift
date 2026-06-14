//
//  ColorExtensions.swift
//  IosAssignment3
//
//  Created by Kyle Burk on 2026-06-12.
//

import SwiftUI

extension Color {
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
    
    static func random() -> Color {
        colors.randomElement() ?? .black
    }
    static let background = Color(.systemBlue)
    static let text = Color(.systemGreen)
    static let bar = Color(.systemGreen)
    static let shadow = Color.black.opacity(0.15)
}

