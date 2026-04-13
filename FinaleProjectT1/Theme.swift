//
//  Theme.swift
//  FinaleProjectT1
//
//  Created by Turki on 07/04/2026.
//

import SwiftUI

extension Color {
    // Primary Brand Colors
    static let beitySand = Color(red: 0xF7/255, green: 0xEF/255, blue: 0xE4/255)
    static let beityBrown = Color(red: 0.36, green: 0.25, blue: 0.22)
    static let beityGold = Color(red: 0.95, green: 0.80, blue: 0.30)
    
    // UI Decoration Shades
    static let beityCardShadow = Color.black.opacity(0.08)
    static let beitySurface = Color.white.opacity(0.9)
    static let beitySecondaryText = Color.beityBrown.opacity(0.7)
}

// Global Corner Radius for that "soft" look
struct BeityTheme {
    static let cornerRadius: CGFloat = 20
    static let shadowRadius: CGFloat = 10
}

