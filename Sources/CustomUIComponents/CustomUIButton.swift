//
//  Theme.swift
//  CustomUIComponents
//
//  Created by Ankit Gupta on 30/12/26.
//

import SwiftUI

/// Represents the visual theme for CustomUIButton.
/// - primary: Use the accent color.
/// - secondary: Use the secondary color.
/// - danger: Use red color for danger or destructive actions.
/// - custom: Use a custom color provided by the user.
public enum Theme {
    case primary
    case secondary
    case danger
    case custom(Color)
}

/// A SwiftUI button styled according to a selected theme.
/// Supports optional system image or custom image alongside the title.
/// Adapts appearance for light and dark modes and supports enabled/disabled states.
public struct CustomUIButton: View {
    @Environment(\.colorScheme) private var colorScheme

    public let title: String
    public let theme: Theme
    public let systemImage: String?
    public let image: Image?
    public let foregroundColor: Color
    public let cornerRadius: CGFloat
    public let padding: CGFloat
    public let isEnabled: Bool
    public let action: () -> Void

    private var resolvedBackground: Color {
        let baseColor: Color
        switch theme {
        case .primary:
            baseColor = .accentColor
        case .secondary:
            baseColor = .secondary
        case .danger:
            baseColor = .red
        case .custom(let c):
            baseColor = c
        }
        return baseColor.opacity(colorScheme == .dark ? 0.9 : 1.0)
    }

    /// Creates a new CustomUIButton.
    /// - Parameters:
    ///   - title: The button's text label.
    ///   - theme: The visual theme to apply.
    ///   - systemImage: Optional SF Symbol name to show next to the title (ignored if `image` is provided).
    ///   - image: Optional custom Image to show next to the title.
    ///   - foregroundColor: The color of the text and image. Default is white.
    ///   - cornerRadius: Corner radius for the button's background. Default is 12.
    ///   - padding: Padding inside the button. Default is 12.
    ///   - isEnabled: Whether the button is enabled. Disabled buttons dim appearance. Default is true.
    ///   - action: Closure to execute when the button is tapped.
    public init(
        title: String,
        theme: Theme,
        systemImage: String? = nil,
        image: Image? = nil,
        foregroundColor: Color = .white,
        cornerRadius: CGFloat = 12,
        padding: CGFloat = 12,
        isEnabled: Bool = true,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.theme = theme
        self.systemImage = systemImage
        self.image = image
        self.foregroundColor = foregroundColor
        self.cornerRadius = cornerRadius
        self.padding = padding
        self.isEnabled = isEnabled
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                if let image = image {
                    image
                } else if let systemImage = systemImage {
                    Image(systemName: systemImage)
                }
                Text(title)
                    .lineLimit(1)
            }
            .padding(padding)
            .foregroundStyle(foregroundColor)
            .background(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .fill(resolvedBackground.opacity(isEnabled ? 1 : 0.5))
            )
            .opacity(isEnabled ? 1 : 0.6)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
        }
        .disabled(!isEnabled)
    }
}

#Preview {
    VStack(spacing: 20) {
        CustomUIButton(title: "Primary", theme: .primary) {
            print("Primary tapped")
        }
        CustomUIButton(title: "Secondary", theme: .secondary, systemImage: "star.fill") {
            print("Secondary tapped")
        }
        CustomUIButton(title: "Danger", theme: .danger, image: Image(systemName: "exclamationmark.triangle.fill")) {
            print("Danger tapped")
        }
        CustomUIButton(title: "Custom", theme: .custom(.purple), systemImage: "heart.fill") {
            print("Custom tapped")
        }
    }
    .padding()
    .previewDisplayName("Light Mode")

    VStack(spacing: 20) {
        CustomUIButton(title: "Primary", theme: .primary) {
            print("Primary tapped")
        }
        CustomUIButton(title: "Secondary", theme: .secondary, systemImage: "star.fill") {
            print("Secondary tapped")
        }
        CustomUIButton(title: "Danger", theme: .danger, image: Image(systemName: "exclamationmark.triangle.fill")) {
            print("Danger tapped")
        }
        CustomUIButton(title: "Custom", theme: .custom(.purple), systemImage: "heart.fill") {
            print("Custom tapped")
        }
    }
    .padding()
    .previewDisplayName("Dark Mode")
    .preferredColorScheme(.dark)
}
