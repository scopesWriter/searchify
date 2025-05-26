//
//  File.swift
//  iOS_Searchify
//
//  Created by Bishoy Badie on 26/05/2025.
//

import SwiftUI

public struct LDSRCHSortMenu: View {
    @Binding public var selectedIndex: Int
    public let options: [String]
    public var label: String
    public var font: Font
    public var backgroundColor: Color
    public var textColor: Color
    public var cornerRadius: CGFloat
    /// Optional icon to display before the menu label
    public var menuIcon: Image?
    
    public init(
        selectedIndex: Binding<Int>,
        options: [String],
        label: String = "Sort By",
        font: Font = .body,
        backgroundColor: Color = Color(.systemGray5),
        textColor: Color = .primary,
        cornerRadius: CGFloat = 8,
        menuIcon: Image? = nil
    ) {
        _selectedIndex = selectedIndex
        self.options = options
        self.label = label
        self.font = font
        self.backgroundColor = backgroundColor
        self.textColor = textColor
        self.cornerRadius = cornerRadius
        self.menuIcon = menuIcon
    }
    
    public var body: some View {
        Menu {
            ForEach(options.indices, id: \.self) { index in
                Button(action: {
                    selectedIndex = index
                }) {
                    HStack {
                        Text(options[index])
                            .font(.body) // Explicitly set
                            .dynamicTypeSize(.xSmall ... .large)
                            .lineLimit(1)
                            .minimumScaleFactor(0.7)
                        if selectedIndex == index {
                            Image(systemName: "checkmark")
                                .dynamicTypeSize(.xSmall ... .large)
                                .lineLimit(1)
                                .minimumScaleFactor(0.7)
                        }
                    }
                    .dynamicTypeSize(.xSmall ... .large)
                }
                .dynamicTypeSize(.xSmall ... .large)
            }
        } label: {
            HStack {
                if let menuIcon = menuIcon {
                    menuIcon
                        .resizable()
                        .scaledToFit()
                        .frame(width: 16, height: 16)
                        .padding(.trailing, 4)
                        .dynamicTypeSize(.xSmall ... .large)
                        .lineLimit(1)
                        .minimumScaleFactor(0.7)
                }
                Text(options[selectedIndex])
                    .font(font)
                    .foregroundColor(textColor)
                    .dynamicTypeSize(.xSmall ... .large)
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
                Image(systemName: "chevron.down")
                    .foregroundColor(textColor)
                    .dynamicTypeSize(.xSmall ... .large)
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
            }
            .padding(.horizontal)
            .padding(.vertical, 6)
            .background(backgroundColor)
            .cornerRadius(cornerRadius)
        }
        .dynamicTypeSize(.xSmall ... .large)
    }
}
