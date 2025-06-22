//
//  File.swift
//  iOS_Searchify
//
//  Created by Bishoy Badie on 26/05/2025.
//

import SwiftUI

public struct LDSRCHRecentSearchList: View {
    private let storageKey: String
    private let maxStoredKeys: Int
    public var onSelect: (String) -> Void
    public var showClearButton: Bool
    public var font: Font
    public var headerColor: Color
    public var textColor: Color
    public var clearButtonColor: Color
    public var itemDeleteIcon: String
    public var itemDeleteTint: Color
    public var isRTL: Bool

    @State private var recentSearches: [String] = []

    public init(
        storageKey: String = "recent_searches",
        maxStoredKeys: Int = 10,
        showClearButton: Bool = true,
        font: Font = .body,
        headerColor: Color = .primary,
        textColor: Color = .primary,
        clearButtonColor: Color = .red,
        itemDeleteIcon: String = "xmark.circle.fill",
        itemDeleteTint: Color = .red,
        isRTL: Bool = true,
        onSelect: @escaping (String) -> Void
    ) {
        self.storageKey = storageKey
        self.maxStoredKeys = maxStoredKeys
        self.showClearButton = showClearButton
        self.font = font
        self.headerColor = headerColor
        self.textColor = textColor
        self.clearButtonColor = clearButtonColor
        self.itemDeleteIcon = itemDeleteIcon
        self.itemDeleteTint = itemDeleteTint
        self.isRTL = isRTL
        self.onSelect = onSelect
    }

    public var body: some View {
        List {
            Section(header:
                Text("Recent Searches")
                    .foregroundColor(headerColor)
                    .font(.headline)
                    .dynamicTypeSize(.xSmall ... .large)
            ) {
                ForEach(recentSearches, id: \.self) { term in
                    Button(action: {
                        onSelect(term)
                    }) {
                        HStack {
                            Text(term)
                                .font(font)
                                .foregroundColor(textColor)
                                .dynamicTypeSize(.xSmall ... .large)

                            Spacer()

                            Button(action: {
                                delete(term: term)
                            }) {
                                Image(systemName: itemDeleteIcon)
                                    .foregroundColor(itemDeleteTint)
                                    .imageScale(.medium)
                                    .dynamicTypeSize(.xSmall ... .large)
                            }
                            .buttonStyle(BorderlessButtonStyle())
                        }
                        .contentShape(Rectangle())
                    }
                    .buttonStyle(PlainButtonStyle())
                }

                if showClearButton && !recentSearches.isEmpty {
                    if #available(iOS 15.0, *) {
                        Button("Clear All", role: .destructive) {
                            clearAll()
                        }
                        .foregroundColor(clearButtonColor)
                        .font(.body)
                        .dynamicTypeSize(.xSmall ... .large)
                    } else {
                        Button("Clear All") {
                            clearAll()
                        }
                        .foregroundColor(clearButtonColor)
                        .font(.body)
                        .dynamicTypeSize(.xSmall ... .large)
                    }
                }
            }
        }
        .onAppear(perform: load)
        .environment(\.layoutDirection, Locale.isRightToLeft ? .rightToLeft : .leftToRight)
    }

    private func load() {
        recentSearches = UserDefaults.standard.stringArray(forKey: storageKey) ?? []
        recentSearches = Array(recentSearches.prefix(maxStoredKeys))
    }

    private func delete(term: String) {
        recentSearches.removeAll { $0 == term }
        recentSearches = Array(recentSearches.prefix(maxStoredKeys))
        UserDefaults.standard.setValue(recentSearches, forKey: storageKey)
    }

    private func clearAll() {
        UserDefaults.standard.removeObject(forKey: storageKey)
        recentSearches = []
    }
}
