//
//  File.swift
//  iOS_Searchify
//
//  Created by Bishoy Badie on 14/04/2025.
//

// UI Components
import SwiftUI

public struct LDSRCHSearchBar: View {
    @Binding var searchText: String
    public var onSelect: (String) -> Void
    public var onSubmit: () -> Void

    private let storageKey: String
    private let maxStoredKeys: Int
    public var showClearButton: Bool
    public var font: Font
    public var headerColor: Color
    public var textColor: Color
    public var clearButtonColor: Color
    public var itemDeleteIcon: String
    public var itemDeleteTint: Color

    @State private var recentSearches: [String] = []

    public init(
        searchText: Binding<String>,
        storageKey: String = "recent_searches",
        maxStoredKeys: Int = 10,
        showClearButton: Bool = true,
        font: Font = .body,
        headerColor: Color = .primary,
        textColor: Color = .primary,
        clearButtonColor: Color = .red,
        itemDeleteIcon: String = "xmark.circle.fill",
        itemDeleteTint: Color = .red,
        onSelect: @escaping (String) -> Void,
        onSubmit: @escaping () -> Void
    ) {
        _searchText = searchText
        self.storageKey = storageKey
        self.maxStoredKeys = maxStoredKeys
        self.showClearButton = showClearButton
        self.font = font
        self.headerColor = headerColor
        self.textColor = textColor
        self.clearButtonColor = clearButtonColor
        self.itemDeleteIcon = itemDeleteIcon
        self.itemDeleteTint = itemDeleteTint
        self.onSelect = onSelect
        self.onSubmit = onSubmit
    }

    public var body: some View {
        List {
            Section(header: Text("Recent Searches").foregroundColor(headerColor)) {
                ForEach(recentSearches, id: \.self) { term in
                    HStack {
                        Button(action: {
                            searchText = term
                            onSelect(term)
                            onSubmit()
                            save(term: term)
                        }) {
                            Text(term)
                                .font(font)
                                .foregroundColor(textColor)
                        }

                        Spacer()

                        Button(action: {
                            delete(term: term)
                        }) {
                            Image(systemName: itemDeleteIcon)
                                .foregroundColor(itemDeleteTint)
                        }
                        .buttonStyle(BorderlessButtonStyle())
                    }
                }

                if showClearButton && !recentSearches.isEmpty {
                    if #available(iOS 15.0, *) {
                        Button("Clear All", role: .destructive) {
                            clearAll()
                        }
                        .foregroundColor(clearButtonColor)
                    } else {
                        Button("Clear All") {
                            clearAll()
                        }
                        .foregroundColor(clearButtonColor)
                    }
                }
            }
        }
        .onAppear(perform: load)
    }

    private func load() {
        recentSearches = UserDefaults.standard.stringArray(forKey: storageKey) ?? []
        recentSearches = Array(recentSearches.prefix(maxStoredKeys))
    }

    private func save(term: String) {
        var current = UserDefaults.standard.stringArray(forKey: storageKey) ?? []
        current.removeAll(where: { $0 == term }) // Remove duplicates
        current.insert(term, at: 0)
        current = Array(current.prefix(maxStoredKeys))
        UserDefaults.standard.setValue(current, forKey: storageKey)
        recentSearches = current
    }

    private func delete(term: String) {
        recentSearches.removeAll { $0 == term }
        UserDefaults.standard.setValue(recentSearches, forKey: storageKey)
    }

    private func clearAll() {
        UserDefaults.standard.removeObject(forKey: storageKey)
        recentSearches = []
    }
}

// public struct LDSRCHSearchBar: View {
//    @Binding var text: String
//    public var placeholder: String
//    public var backgroundColor: Color
//    public var cornerRadius: CGFloat
//    public var iconColor: Color
//    public var textColor: Color
//    public var font: Font
//    public var padding: EdgeInsets
//    public var placeholderBackgroundColor: Color
//    public var onSearch: (() -> Void)?
//
//    @FocusState private var isFocused: Bool
//
//    public init(
//        text: Binding<String>,
//        placeholder: String = "Search",
//        backgroundColor: Color = Color(.systemGray6),
//        cornerRadius: CGFloat = 8,
//        iconColor: Color = .gray,
//        textColor: Color = .primary,
//        font: Font = .body,
//        padding: EdgeInsets = EdgeInsets(top: 8, leading: 8, bottom: 8, trailing: 8),
//        placeholderBackgroundColor: Color = Color.clear,
//        onSearch: (() -> Void)? = nil
//    ) {
//        _text = text
//        self.placeholder = placeholder
//        self.backgroundColor = backgroundColor
//        self.cornerRadius = cornerRadius
//        self.iconColor = iconColor
//        self.textColor = textColor
//        self.font = font
//        self.padding = padding
//        self.placeholderBackgroundColor = placeholderBackgroundColor
//        self.onSearch = onSearch
//    }
//
//    public var body: some View {
//        HStack {
//            Image(systemName: "magnifyingglass")
//                .foregroundColor(iconColor)
//
//            ZStack(alignment: .leading) {
//                if text.isEmpty {
//                    Text(placeholder)
//                        .foregroundColor(textColor.opacity(0.5))
//                        .font(font)
//                        .padding(padding)
//                        .background(placeholderBackgroundColor)
//                        .cornerRadius(cornerRadius)
//                }
//
//                TextField("", text: $text)
//                    .focused($isFocused)
//                    .foregroundColor(textColor)
//                    .font(font)
//                    .padding(padding)
//                    .background(backgroundColor)
//                    .cornerRadius(cornerRadius)
//                    .submitLabel(.search)
//                    .onSubmit {
//                        handleSearchSubmit()
//                    }
//            }
//        }
//        .padding(.horizontal)
//    }
//
//    private func handleSearchSubmit() {
//        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
//        guard !trimmed.isEmpty else { return }
//
//        var recent = UserDefaults.standard.stringArray(forKey: "recent_searches") ?? []
//        if !recent.contains(where: { $0.caseInsensitiveCompare(trimmed) == .orderedSame }) {
//            recent.insert(trimmed, at: 0)
//            recent = Array(recent.prefix(10))
//            UserDefaults.standard.set(recent, forKey: "recent_searches")
//        }
//
//        onSearch?()
//    }
// }

// public struct LDSRCHSearchBar: View {
//    @Binding var text: String
//    @State private var showHistory: Bool = false
//    public var onSearch: (() -> Void)?
//
//    public var placeholder: String
//    public var backgroundColor: Color
//    public var cornerRadius: CGFloat
//    public var iconColor: Color
//    public var textColor: Color
//    public var font: Font
//    public var padding: EdgeInsets
//    public var placeholderBackgroundColor: Color
//
//    @FocusState private var isFocused: Bool
//
//    public init(
//        text: Binding<String>,
//        placeholder: String = "Search",
//        backgroundColor: Color = Color(.systemGray6),
//        cornerRadius: CGFloat = 8,
//        iconColor: Color = .gray,
//        textColor: Color = .primary,
//        font: Font = .body,
//        padding: EdgeInsets = EdgeInsets(top: 8, leading: 8, bottom: 8, trailing: 8),
//        placeholderBackgroundColor: Color = Color.clear,
//        onSearch: (() -> Void)? = nil
//    ) {
//        _text = text
//        self.placeholder = placeholder
//        self.backgroundColor = backgroundColor
//        self.cornerRadius = cornerRadius
//        self.iconColor = iconColor
//        self.textColor = textColor
//        self.font = font
//        self.padding = padding
//        self.placeholderBackgroundColor = placeholderBackgroundColor
//        self.onSearch = onSearch
//    }
//
//    public var body: some View {
//        VStack(spacing: 8) {
//            HStack {
//                Image(systemName: "magnifyingglass")
//                    .foregroundColor(iconColor)
//
//                ZStack(alignment: .leading) {
//                    if text.isEmpty {
//                        Text(placeholder)
//                            .foregroundColor(textColor.opacity(0.5))
//                            .font(font)
//                            .padding(padding)
//                            .background(placeholderBackgroundColor)
//                            .cornerRadius(cornerRadius)
//                    }
//
//                    TextField("", text: $text, onEditingChanged: { editing in
//                        if editing {
//                            showHistory = true
//                        }
//                    })
//                    .focused($isFocused)
//                    .foregroundColor(textColor)
//                    .font(font)
//                    .padding(padding)
//                    .background(backgroundColor)
//                    .cornerRadius(cornerRadius)
//                    .submitLabel(.search)
//                    .onSubmit {
//                        handleSearchSubmit()
//                    }
//                }
//            }
//            .padding(.horizontal)
//
//            if showHistory {
//                LDSRCHRecentSearchList(
//                    searchText: $text,
//                    onSelect: { selected in
//                        text = selected
//                        handleSearchSubmit()
//                    }, onSubmit: {
//                        handleSearchSubmit()
//                    }
//                )
//            }
//        }
//    }
//
//    private func handleSearchSubmit() {
//        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
//        guard !trimmed.isEmpty else { return }
//
//        var recent = UserDefaults.standard.stringArray(forKey: "recent_searches") ?? []
//        if !recent.contains(where: { $0.caseInsensitiveCompare(trimmed) == .orderedSame }) {
//            recent.insert(trimmed, at: 0)
//            recent = Array(recent.prefix(10))
//            UserDefaults.standard.set(recent, forKey: "recent_searches")
//        }
//
//        showHistory = false
//        onSearch?()
//    }
// }

public struct LDSRCHFilterChip: View {
    public let label: String
    public let isSelected: Bool
    public let action: () -> Void
    public var selectedColor: Color
    public var unselectedColor: Color
    public var selectedTextColor: Color
    public var unselectedTextColor: Color
    public var font: Font

    public init(
        label: String,
        isSelected: Bool,
        selectedColor: Color = .blue,
        unselectedColor: Color = .gray.opacity(0.2),
        selectedTextColor: Color = .white,
        unselectedTextColor: Color = .primary,
        font: Font = .body,
        action: @escaping () -> Void
    ) {
        self.label = label
        self.isSelected = isSelected
        self.selectedColor = selectedColor
        self.unselectedColor = unselectedColor
        self.selectedTextColor = selectedTextColor
        self.unselectedTextColor = unselectedTextColor
        self.font = font
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            Text(label)
                .font(font)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(isSelected ? selectedColor : unselectedColor)
                .foregroundColor(isSelected ? selectedTextColor : unselectedTextColor)
                .cornerRadius(16)
        }
    }
}

public struct LDSRCHSortMenu: View {
    @Binding public var selectedIndex: Int
    public let options: [String]
    public var label: String
    public var font: Font
    public var backgroundColor: Color
    public var textColor: Color
    public var cornerRadius: CGFloat

    public init(
        selectedIndex: Binding<Int>,
        options: [String],
        label: String = "Sort By",
        font: Font = .body,
        backgroundColor: Color = Color(.systemGray5),
        textColor: Color = .primary,
        cornerRadius: CGFloat = 8
    ) {
        _selectedIndex = selectedIndex
        self.options = options
        self.label = label
        self.font = font
        self.backgroundColor = backgroundColor
        self.textColor = textColor
        self.cornerRadius = cornerRadius
    }

    public var body: some View {
        Menu {
            ForEach(options.indices, id: \..self) { index in
                Button(action: {
                    selectedIndex = index
                }) {
                    HStack {
                        Text(options[index])
                        if selectedIndex == index {
                            Image(systemName: "checkmark")
                        }
                    }
                }
            }
        } label: {
            HStack {
                Text("\(label): \(options[selectedIndex])")
                    .font(font)
                    .foregroundColor(textColor)
                Image(systemName: "chevron.down")
                    .foregroundColor(textColor)
            }
            .padding(.horizontal)
            .padding(.vertical, 6)
            .background(backgroundColor)
            .cornerRadius(cornerRadius)
        }
    }
}

public struct LDSRCHResultList<Result: LDSRCHStorable>: View {
    public let results: [Result]
    public var titleFont: Font
    public var subtitleFont: Font
    public var subtitleColor: Color
    public var rowSpacing: CGFloat

    public init(
        results: [Result],
        titleFont: Font = .headline,
        subtitleFont: Font = .subheadline,
        subtitleColor: Color = .gray,
        rowSpacing: CGFloat = 8
    ) {
        self.results = results
        self.titleFont = titleFont
        self.subtitleFont = subtitleFont
        self.subtitleColor = subtitleColor
        self.rowSpacing = rowSpacing
    }

    public var body: some View {
        List(results) { item in
            VStack(alignment: .leading, spacing: rowSpacing) {
                Text(item.title).font(titleFont)
                if let subtitle = item.subtitle {
                    Text(subtitle).font(subtitleFont).foregroundColor(subtitleColor)
                }
            }
        }
    }
}

// public struct LDSRCHRecentSearchList: View {
//    private let storageKey: String
//    public var onSelect: (String) -> Void
//    public var showClearButton: Bool
//    public var font: Font
//    public var headerColor: Color
//    public var textColor: Color
//    public var clearButtonColor: Color
//    public var itemDeleteIcon: String
//    public var itemDeleteTint: Color
//
//    @State private var recentSearches: [String] = []
//
//    public init(
//        storageKey: String = "recent_searches",
//        showClearButton: Bool = true,
//        font: Font = .body,
//        headerColor: Color = .primary,
//        textColor: Color = .primary,
//        clearButtonColor: Color = .red,
//        itemDeleteIcon: String = "xmark.circle.fill",
//        itemDeleteTint: Color = .red,
//        onSelect: @escaping (String) -> Void
//    ) {
//        self.storageKey = storageKey
//        self.showClearButton = showClearButton
//        self.font = font
//        self.headerColor = headerColor
//        self.textColor = textColor
//        self.clearButtonColor = clearButtonColor
//        self.itemDeleteIcon = itemDeleteIcon
//        self.itemDeleteTint = itemDeleteTint
//        self.onSelect = onSelect
//    }
//
//    public var body: some View {
//        List {
//            Section(header: Text("Recent Searches").foregroundColor(headerColor)) {
//                ForEach(recentSearches, id: \.self) { term in
//                    HStack {
//                        Button(action: {
//                            onSelect(term)
//                        }) {
//                            Text(term)
//                                .font(font)
//                                .foregroundColor(textColor)
//                        }
//
//                        Spacer()
//
//                        Button(action: {
//                            delete(term: term)
//                        }) {
//                            Image(systemName: itemDeleteIcon)
//                                .foregroundColor(itemDeleteTint)
//                        }
//                        .buttonStyle(BorderlessButtonStyle())
//                    }
//                }
//
//                if showClearButton && !recentSearches.isEmpty {
//                    if #available(iOS 15.0, *) {
//                        Button("Clear All", role: .destructive) {
//                            clearAll()
//                        }
//                        .foregroundColor(clearButtonColor)
//                    } else {
//                        Button("Clear All") {
//                            clearAll()
//                        }
//                        .foregroundColor(clearButtonColor)
//                    }
//                }
//            }
//        }
//        .onAppear(perform: load)
//    }
//
//    private func load() {
//        recentSearches = UserDefaults.standard.stringArray(forKey: storageKey) ?? []
//    }
//
//    private func delete(term: String) {
//        recentSearches.removeAll { $0 == term }
//        UserDefaults.standard.setValue(recentSearches, forKey: storageKey)
//    }
//
//    private func clearAll() {
//        UserDefaults.standard.removeObject(forKey: storageKey)
//        recentSearches = []
//    }
// }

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
        self.onSelect = onSelect
    }

    public var body: some View {
        List {
            Section(header: Text("Recent Searches").foregroundColor(headerColor)) {
                ForEach(recentSearches, id: \.self) { term in
                    HStack {
                        Button(action: {
                            onSelect(term)
                        }) {
                            Text(term)
                                .font(font)
                                .foregroundColor(textColor)
                        }

                        Spacer()

                        Button(action: {
                            delete(term: term)
                        }) {
                            Image(systemName: itemDeleteIcon)
                                .foregroundColor(itemDeleteTint)
                        }
                        .buttonStyle(BorderlessButtonStyle())
                    }
                }

                if showClearButton && !recentSearches.isEmpty {
                    if #available(iOS 15.0, *) {
                        Button("Clear All", role: .destructive) {
                            clearAll()
                        }
                        .foregroundColor(clearButtonColor)
                    } else {
                        Button("Clear All") {
                            clearAll()
                        }
                        .foregroundColor(clearButtonColor)
                    }
                }
            }
        }
        .onAppear(perform: load)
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

// public struct LDSRCHRecentSearchList: View {
//    @Binding var searchText: String
//    public var onSubmit: () -> Void
//    public var onSelect: (String) -> Void
//
//    @State private var recentSearches: [String] = []
//
//    private let storageKey: String
//    private let maxStoredKeys: Int
//    public var showClearButton: Bool
//    public var font: Font
//    public var headerColor: Color
//    public var textColor: Color
//    public var clearButtonColor: Color
//    public var itemDeleteIcon: String
//    public var itemDeleteTint: Color
//
//    public init(
//        searchText: Binding<String>,
//        storageKey: String = "recent_searches",
//        maxStoredKeys: Int = 10,
//        showClearButton: Bool = true,
//        font: Font = .body,
//        headerColor: Color = .primary,
//        textColor: Color = .primary,
//        clearButtonColor: Color = .red,
//        itemDeleteIcon: String = "xmark.circle.fill",
//        itemDeleteTint: Color = .red,
//        onSelect: @escaping (String) -> Void,
//        onSubmit: @escaping () -> Void
//    ) {
//        self.storageKey = storageKey
//        self.maxStoredKeys = maxStoredKeys
//        self.showClearButton = showClearButton
//        self.font = font
//        self.headerColor = headerColor
//        self.textColor = textColor
//        self.clearButtonColor = clearButtonColor
//        self.itemDeleteIcon = itemDeleteIcon
//        self.itemDeleteTint = itemDeleteTint
//        self.onSelect = onSelect
//        self.onSubmit = onSubmit
//        _searchText = searchText
//    }
//
//    public var body: some View {
//        List {
//            Section(header: Text("Recent Searches")) {
//                ForEach(recentSearches, id: \.self) { term in
//                    Button(action: {
//                        onSelect(term)
//                    }) {
//                        HStack {
//                            Text(term)
//                            Spacer()
//                            Image(systemName: "arrow.up.left")
//                        }
//                    }
//                }
//
//                if !recentSearches.isEmpty {
//                    Button("Clear All", role: .destructive) {
//                        clearAll()
//                    }
//                }
//            }
//        }
//        .onAppear(perform: load)
//    }
//
//    private func load() {
//        recentSearches = UserDefaults.standard.stringArray(forKey: "recent_searches") ?? []
//    }
//
//    private func clearAll() {
//        UserDefaults.standard.removeObject(forKey: "recent_searches")
//        recentSearches = []
//    }
// }
