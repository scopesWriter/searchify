// LDSRCHEngine.swift
import Combine
import Foundation

/// Engine handling search, filter, and sort logic
public final class LDSRCHEngine<DataType: LDSRCHStorable>: ObservableObject {
    @Published public private(set) var results: [DataType] = []

    private var originalData: [DataType] = []

    public init(data: [DataType]) {
        originalData = data
        results = data
    }

    public func search(query: String) {
        let lowercasedQuery = query.lowercased()
        results = originalData.filter {
            $0.title.lowercased().contains(lowercasedQuery) ||
                ($0.subtitle?.lowercased().contains(lowercasedQuery) ?? false)
        }
    }

    public func filter(using filters: Set<LDSRCHFilter>) {
        results = results.filter { item in
            filters.allSatisfy { filter in
                item.metadata?[filter.key] as? String == filter.value
            }
        }
    }

    public func sort(by option: LDSRCHSortingOption) {
        switch option {
        case let .ascending(sorter):
            results.sort(by: sorter)
        case let .descending(sorter):
            results.sort { !sorter($0, $1) }
        }
    }

    public func reset() {
        results = originalData
    }
}

// UI Components
import SwiftUI

public struct LDSRCHSearchBar: View {
    @Binding var text: String
    public var placeholder: String
    public var backgroundColor: Color
    public var cornerRadius: CGFloat
    public var iconColor: Color
    public var textColor: Color

    public init(
        text: Binding<String>,
        placeholder: String = "Search",
        backgroundColor: Color = Color(.systemGray6),
        cornerRadius: CGFloat = 8,
        iconColor: Color = .gray,
        textColor: Color = .primary
    ) {
        _text = text
        self.placeholder = placeholder
        self.backgroundColor = backgroundColor
        self.cornerRadius = cornerRadius
        self.iconColor = iconColor
        self.textColor = textColor
    }

    public var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(iconColor)
            TextField(placeholder, text: $text)
                .foregroundColor(textColor)
                .padding(8)
                .background(backgroundColor)
                .cornerRadius(cornerRadius)
        }
        .padding(.horizontal)
    }
}

public struct LDSRCHFilterChip: View {
    public let label: String
    public let isSelected: Bool
    public let action: () -> Void
    public var selectedColor: Color = .blue
    public var unselectedColor: Color = .gray.opacity(0.2)
    public var textColor: Color = .primary

    public init(label: String, isSelected: Bool, selectedColor: Color = .blue, unselectedColor: Color = .gray.opacity(0.2), textColor: Color = .primary, action: @escaping () -> Void) {
        self.label = label
        self.isSelected = isSelected
        self.selectedColor = selectedColor
        self.unselectedColor = unselectedColor
        self.textColor = textColor
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            Text(label)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(isSelected ? selectedColor : unselectedColor)
                .foregroundColor(isSelected ? .white : textColor)
                .cornerRadius(16)
        }
    }
}

public struct LDSRCHSortMenu: View {
    @Binding public var selectedIndex: Int
    public let options: [String]
    public var label: String = "Sort By"

    public init(selectedIndex: Binding<Int>, options: [String], label: String = "Sort By") {
        _selectedIndex = selectedIndex
        self.options = options
        self.label = label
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
                Image(systemName: "chevron.down")
            }
            .padding(.horizontal)
            .padding(.vertical, 6)
            .background(Color(.systemGray5))
            .cornerRadius(8)
        }
    }
}

public struct LDSRCHResultList<Result: LDSRCHStorable>: View {
    public let results: [Result]
    public var titleFont: Font = .headline
    public var subtitleFont: Font = .subheadline
    public var subtitleColor: Color = .gray

    public init(
        results: [Result],
        titleFont: Font = .headline,
        subtitleFont: Font = .subheadline,
        subtitleColor: Color = .gray
    ) {
        self.results = results
        self.titleFont = titleFont
        self.subtitleFont = subtitleFont
        self.subtitleColor = subtitleColor
    }

    public var body: some View {
        List(results) { item in
            VStack(alignment: .leading) {
                Text(item.title).font(titleFont)
                if let subtitle = item.subtitle {
                    Text(subtitle).font(subtitleFont).foregroundColor(subtitleColor)
                }
            }
        }
    }
}

public struct LDSRCHRecentSearchList: View {
    private let storageKey: String
    public var onSelect: (String) -> Void
    public var showClearButton: Bool

    @State private var recentSearches: [String] = []

    public init(
        storageKey: String = "recent_searches",
        showClearButton: Bool = true,
        onSelect: @escaping (String) -> Void
    ) {
        self.storageKey = storageKey
        self.showClearButton = showClearButton
        self.onSelect = onSelect
    }

    public var body: some View {
        List {
            Section(header: Text("Recent Searches")) {
                ForEach(recentSearches, id: \.self) { term in
                    Button(action: {
                        onSelect(term)
                    }) {
                        Text(term)
                    }
                }
                if showClearButton && !recentSearches.isEmpty {
                    if #available(iOS 15.0, *) {
                        Button("Clear All", role: .destructive) {
                            clearAll()
                        }
                    } else {
                        Button("Clear All") {
                            clearAll()
                        }
                    }
                }
            }
        }
        .onAppear(perform: load)
    }

    private func load() {
        recentSearches = UserDefaults.standard.stringArray(forKey: storageKey) ?? []
    }

    private func clearAll() {
        UserDefaults.standard.removeObject(forKey: storageKey)
        recentSearches = []
    }
}
