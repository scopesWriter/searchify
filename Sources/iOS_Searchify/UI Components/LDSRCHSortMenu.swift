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
    public var isRTL: Bool
    
    public init(
        selectedIndex: Binding<Int>,
        options: [String],
        label: String = "Sort By",
        font: Font = .body,
        backgroundColor: Color = Color(.systemGray5),
        textColor: Color = .primary,
        cornerRadius: CGFloat = 8,
        menuIcon: Image? = nil,
        isRTL: Bool = true
    ) {
        _selectedIndex = selectedIndex
        self.options = options
        self.label = label
        self.font = font
        self.backgroundColor = backgroundColor
        self.textColor = textColor
        self.cornerRadius = cornerRadius
        self.menuIcon = menuIcon
        self.isRTL = isRTL
    }
    
    public var body: some View {
        Menu {
            ForEach(options.indices, id: \.self) { index in
                Button(action: {
                    selectedIndex = index
                }) {
                    HStack {
                        if isRTL {
                            if selectedIndex == index {
                                Image(systemName: "checkmark")
                                    .dynamicTypeSize(.xSmall ... .large)
                            }
                            Text(options[index])
                                .font(font)
                                .dynamicTypeSize(.xSmall ... .large)
                        } else {
                            Text(options[index])
                                .font(font)
                                .dynamicTypeSize(.xSmall ... .large)
                            if selectedIndex == index {
                                Image(systemName: "checkmark")
                                    .dynamicTypeSize(.xSmall ... .large)
                            }
                        }
                    }
                    .dynamicTypeSize(.xSmall ... .large)
                }
                .dynamicTypeSize(.xSmall ... .large)
            }
        } label: {
            HStack {
                if isRTL {
                    Image(systemName: "chevron.down")
                        .foregroundColor(textColor)
                        .dynamicTypeSize(.xSmall ... .large)
                    Text(options[selectedIndex])
                        .font(font)
                        .foregroundColor(textColor)
                        .dynamicTypeSize(.xSmall ... .large)
                    if let menuIcon = menuIcon {
                        menuIcon
                            .resizable()
                            .scaledToFit()
                            .frame(minWidth: 16, idealWidth: 20, maxWidth: 24)
                            .frame(minHeight: 16, idealHeight: 20, maxHeight: 24)
                            .padding(.leading, 4)
                            .dynamicTypeSize(.xSmall ... .large)
                    }
                } else {
                    if let menuIcon = menuIcon {
                        menuIcon
                            .resizable()
                            .scaledToFit()
                            .frame(minWidth: 16, idealWidth: 20, maxWidth: 24)
                            .frame(minHeight: 16, idealHeight: 20, maxHeight: 24)
                            .padding(.trailing, 4)
                            .dynamicTypeSize(.xSmall ... .large)
                    }
                    Text(options[selectedIndex])
                        .font(font)
                        .foregroundColor(textColor)
                        .dynamicTypeSize(.xSmall ... .large)
                    Image(systemName: "chevron.down")
                        .foregroundColor(textColor)
                        .dynamicTypeSize(.xSmall ... .large)
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 6)
            .background(backgroundColor)
            .cornerRadius(cornerRadius)
        }
        .dynamicTypeSize(.xSmall ... .large)
        .environment(\.layoutDirection, Locale.isRightToLeft ? .rightToLeft : .leftToRight)
    }
}
