//
//  File.swift
//  iOS_Searchify
//
//  Created by Bishoy Badie on 26/05/2025.
//

import SwiftUI

public struct LDSRCHSearchBar: View {
    @Binding var text: String
    public var placeholder: String
    public var backgroundColor: Color
    public var cornerRadius: CGFloat
    public var iconColor: Color
    public var textColor: Color
    public var font: Font
    public var padding: EdgeInsets
    public var placeholderBackgroundColor: Color
    public var icon: String // New parameter for icon
    public var onSearch: (() -> Void)?
    public var isRTL: Bool

    @FocusState private var isFocused: Bool

    public init(
        text: Binding<String>,
        placeholder: String = "Search",
        backgroundColor: Color = Color(.systemGray6),
        cornerRadius: CGFloat = 8,
        iconColor: Color = .gray,
        textColor: Color = .primary,
        font: Font = .body,
        padding: EdgeInsets = EdgeInsets(top: 8, leading: 8, bottom: 8, trailing: 8),
        placeholderBackgroundColor: Color = Color.clear,
        icon: String = "magnifyingglass", // Default value set to "magnifyingglass"
        onSearch: (() -> Void)? = nil,
        isRTL: Bool = true
    ) {
        _text = text
        self.placeholder = placeholder
        self.backgroundColor = backgroundColor
        self.cornerRadius = cornerRadius
        self.iconColor = iconColor
        self.textColor = textColor
        self.font = font
        self.padding = padding
        self.placeholderBackgroundColor = placeholderBackgroundColor
        self.icon = icon
        self.onSearch = onSearch
        self.isRTL = isRTL
    }

    public var body: some View {
        HStack(spacing: 8) {
            Image(systemName: icon) // Use the configurable icon
                .foregroundColor(iconColor)
                .imageScale(.medium)
                .dynamicTypeSize(.xSmall ... .large)

            ZStack(alignment: .leading) {
                if text.isEmpty {
                    Text(placeholder)
                        .foregroundColor(textColor.opacity(0.5))
                        .font(font)
                        .padding(padding)
                        .background(placeholderBackgroundColor)
                        .cornerRadius(cornerRadius)
                        .dynamicTypeSize(.xSmall ... .large)
                }

                TextField("", text: $text)
                    .focused($isFocused)
                    .foregroundColor(textColor)
                    .font(font)
                    .padding(padding)
                    .background(backgroundColor)
                    .cornerRadius(cornerRadius)
                    .submitLabel(.search)
                    .onSubmit {
                        handleSearchSubmit()
                    }
                    .dynamicTypeSize(.xSmall ... .large)
            }
        }
        .padding(.horizontal)
        .dynamicTypeSize(.xSmall ... .large)
        .environment(\.layoutDirection, Locale.isRightToLeft ? .rightToLeft : .leftToRight)
    }

    private func handleSearchSubmit() {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }

        var recent = UserDefaults.standard.stringArray(forKey: "recent_searches") ?? []
        if !recent.contains(where: { $0.caseInsensitiveCompare(trimmed) == .orderedSame }) {
            recent.insert(trimmed, at: 0)
            recent = Array(recent.prefix(10))
            UserDefaults.standard.set(recent, forKey: "recent_searches")
        }

        onSearch?()
    }
}
