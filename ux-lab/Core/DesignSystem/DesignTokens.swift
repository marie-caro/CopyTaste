import SwiftUI

enum Spacing {
    static let xs: CGFloat = 4
    static let sm: CGFloat = 8
    static let md: CGFloat = 16
    static let lg: CGFloat = 24
    static let xl: CGFloat = 32
}

enum Colors {
    static let primary = Color.blue
    static let background = Color(.systemBackground)
    static let textPrimary = Color.primary
    static let danger = Color.red
}

enum Radius {
    static let small: CGFloat = 8
    static let medium: CGFloat = 12
    static let large: CGFloat = 20
}

enum Animations {
    static let fast = 0.15
    static let normal = 0.25
    static let slow = 0.4
}
