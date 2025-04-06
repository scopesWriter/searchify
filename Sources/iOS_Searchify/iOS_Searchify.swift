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
    public var placeholder: String = "Search"

    public init(text: Binding<String>, placeholder: String = "Search") {
        _text = text
        self.placeholder = placeholder
    }

    public var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
            TextField(placeholder, text: $text)
                .textFieldStyle(PlainTextFieldStyle())
                .padding(8)
                .background(Color(.systemGray6))
                .cornerRadius(8)
        }
        .padding(.horizontal)
    }
}

public struct LDSRCHFilterChip: View {
    public let label: String
    public let isSelected: Bool
    public let action: () -> Void

    public init(
        label: String,
        isSelected: Bool,
        action: @escaping () -> Void
    ) {
        self.label = label
        self.isSelected = isSelected
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            Text(label)
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(isSelected ? Color.blue : Color.gray.opacity(0.2))
                .foregroundColor(isSelected ? .white : .primary)
                .cornerRadius(16)
        }
    }
}

public struct LDSRCHSortMenu: View {
    @Binding public var selectedIndex: Int
    public let options: [String]

    public init(selectedIndex: Binding<Int>, options: [String]) {
        _selectedIndex = selectedIndex
        self.options = options
    }

    public var body: some View {
        Picker("Sort By", selection: $selectedIndex) {
            ForEach(0 ..< options.count, id: \..self) { index in
                Text(options[index])
            }
        }
        .pickerStyle(SegmentedPickerStyle())
    }
}

public struct LDSRCHResultList<Result: LDSRCHStorable>: View {
    public let results: [Result]
    //TODO: - need a closure for select action

    public init(results: [Result]) {
        self.results = results
    }

    public var body: some View {
        List(results) { item in
            VStack(alignment: .leading) {
                Text(item.title).font(.headline)
                if let subtitle = item.subtitle {
                    Text(subtitle).font(.subheadline).foregroundColor(.gray)
                }
            }
        }
    }
}
