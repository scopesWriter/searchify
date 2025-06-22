//
//  File.swift
//  iOS_Searchify
//
//  Created by Bishoy Badie on 26/05/2025.
//

import SwiftUI

public struct LDSRCHFilterChip: View {
    public let label: String
    public let isSelected: Bool
    public let action: () -> Void
    public var selectedColor: Color
    public var unselectedColor: Color
    public var selectedTextColor: Color
    public var unselectedTextColor: Color
    public var font: Font
    public var icon: Image?
    public var showCheckmark: Bool
    public var isRTL: Bool

    public init(
        label: String,
        isSelected: Bool,
        selectedColor: Color = .blue,
        unselectedColor: Color = .gray.opacity(0.2),
        selectedTextColor: Color = .white,
        unselectedTextColor: Color = .primary,
        font: Font = .body,
        icon: Image? = nil,
        showCheckmark: Bool = true,
        isRTL: Bool = true,
        action: @escaping () -> Void
    ) {
        self.label = label
        self.isSelected = isSelected
        self.selectedColor = selectedColor
        self.unselectedColor = unselectedColor
        self.selectedTextColor = selectedTextColor
        self.unselectedTextColor = unselectedTextColor
        self.font = font
        self.icon = icon
        self.showCheckmark = showCheckmark
        self.isRTL = isRTL
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            HStack(spacing: 4) {
                if let icon = icon {
                    icon
                        .resizable()
                        .scaledToFit()
                        .frame(width: 16, height: 16)
                        .dynamicTypeSize(.xSmall ... .accessibility1)
                } else if showCheckmark && isSelected {
                    Image(systemName: "checkmark")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 12, height: 12)
                        .dynamicTypeSize(.xSmall ... .accessibility1)
                }
                Text(label)
                    .font(font)
                    .dynamicTypeSize(.xSmall ... .accessibility1)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .background(isSelected ? selectedColor : unselectedColor)
            .foregroundColor(isSelected ? selectedTextColor : unselectedTextColor)
            .cornerRadius(16)
        }
        .environment(\.layoutDirection, Locale.isRightToLeft ? .rightToLeft : .leftToRight)
    }
}
