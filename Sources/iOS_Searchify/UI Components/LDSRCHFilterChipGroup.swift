//
//  File.swift
//  iOS_Searchify
//
//  Created by Bishoy Badie on 06/05/2025.
//

import SwiftUI

// MARK: - Layout Options ✨

public struct LDSRCHChipOption: Identifiable, Hashable {
    public let id: Int // Local unique ID for SwiftUI use
    public let serverID: Int? // Optional backend ID for mapping
    public let name: String
    public let title: String
    
    public init(id: Int, serverID: Int? = nil, name: String, title: String) {
        self.id = id
        self.serverID = serverID
        self.name = name
        self.title = title
    }
}

// MARK: - ChipOption Array Generation Helpers

public extension LDSRCHChipOption {
    /// Generates an array of ChipOption with unique IDs from an array of (name, title) pairs.
    static func generateUnique(from items: [(name: String, title: String)]) -> [LDSRCHChipOption] {
        return items.enumerated().map { index, item in
            LDSRCHChipOption(id: index, name: item.name, title: item.title)
        }
    }
    
    /// Generates a deduplicated array of ChipOption (by name-title) with unique IDs from an array of (name, title) pairs.
    static func generateDeduplicated(from items: [(name: String, title: String)]) -> [LDSRCHChipOption] {
        var seen = Set<String>()
        var result: [LDSRCHChipOption] = []
        
        for (index, item) in items.enumerated() {
            let key = "\(item.name)-\(item.title)"
            if !seen.contains(key) {
                result.append(LDSRCHChipOption(id: index, name: item.name, title: item.title))
                seen.insert(key)
            }
        }
        
        return result
    }
    
    static func fromServerItems(_ items: [ServerChipItem]) -> [LDSRCHChipOption] {
        var seen = Set<Int>() // use serverID only
        var result: [LDSRCHChipOption] = []
        
        for (index, item) in items.enumerated() {
            guard !seen.contains(item.serverID) else { continue }
            
            result.append(
                LDSRCHChipOption(id: index, serverID: item.serverID, name: item.name, title: item.title)
            )
            seen.insert(item.serverID)
        }
        
        return result
    }
}

public struct ServerChipItem {
    public let serverID: Int
    public let name: String
    public let title: String
    
    public init(serverID: Int, name: String, title: String) {
        self.serverID = serverID
        self.name = name
        self.title = title
    }
}

public enum LDSRCHChipGroupStyle {
    case menu
    case carousel
    case bottomSheet
}

public struct LDSRCHChipStyle {
    public var selectedColor: Color = .blue
    public var unselectedColor: Color = .gray.opacity(0.2)
    public var selectedTextColor: Color = .white
    public var unselectedTextColor: Color = .primary
    public var font: Font = .body
    public var icon: Image?
    public var showCheckmark: Bool = false
    
    public init(
        selectedColor: Color = .blue,
        unselectedColor: Color = .gray.opacity(0.2),
        selectedTextColor: Color = .white,
        unselectedTextColor: Color = .primary,
        font: Font = .body,
        icon: Image? = nil,
        showCheckmark: Bool = false
    ) {
        self.selectedColor = selectedColor
        self.unselectedColor = unselectedColor
        self.selectedTextColor = selectedTextColor
        self.unselectedTextColor = unselectedTextColor
        self.font = font
        self.icon = icon
        self.showCheckmark = showCheckmark
    }
}

public struct LDSRCHFilterChipGroup: View {
    public let options: [LDSRCHChipOption]
    @Binding public var selectedOptions: Set<Int>
    public var style: LDSRCHChipGroupStyle
    public var title: String
    public var allowsMultipleSelection: Bool
    public var chipStyle: LDSRCHChipStyle
    public var onOptionTap: ((LDSRCHChipOption) -> Void)?
    public var isRTL: Bool
    
    public init(
        title: String,
        options: [LDSRCHChipOption],
        selectedOptions: Binding<Set<Int>>,
        style: LDSRCHChipGroupStyle = .carousel,
        allowsMultipleSelection: Bool = true,
        chipStyle: LDSRCHChipStyle = LDSRCHChipStyle(),
        onOptionTap: ((LDSRCHChipOption) -> Void)? = nil,
        isRTL: Bool = true
    ) {
        let idSet = Set(options.map { $0.id })
        assert(idSet.count == options.count, "⚠️ Duplicate IDs found in ChipOption list. Ensure each ChipOption has a unique id.")
        
        self.title = title
        self.options = options
        _selectedOptions = selectedOptions
        self.style = style
        self.allowsMultipleSelection = allowsMultipleSelection
        self.chipStyle = chipStyle
        self.onOptionTap = onOptionTap
        self.isRTL = isRTL
    }
    
    public var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
            
            switch style {
            case .carousel:
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        chipViews
                    }
                }
                
            case .menu:
                Menu {
                    ForEach(options) { option in
                        Button {
                            toggle(option)
                        } label: {
                            Label(option.title, systemImage: selectedOptions.contains(option.id) ? "checkmark" : "")
                        }
                    }
                } label: {
                    Label("Select \(title)", systemImage: "line.horizontal.3.decrease.circle")
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(8)
                }
                
            case .bottomSheet:
                VStack(alignment: .leading, spacing: 16) {
                    ForEach(options) { option in
                        VStack(spacing: 5) {
                            Button(action: {
                                toggle(option)
                            }) {
                                HStack {
                                    Text(option.title)
                                        .foregroundColor(.primary)
                                    Spacer()
                                    if selectedOptions.contains(option.id) {
                                        Image(systemName: "largecircle.fill.circle")
                                            .foregroundColor(.black)
                                    } else {
                                        Image(systemName: "circle")
                                            .foregroundColor(.gray)
                                    }
                                }
                                .padding(.vertical, 8)
                            }
                            Divider()
                        }
                    }
                    Spacer()
                }
                .padding(.horizontal)
            }
        }
        .environment(\.layoutDirection, Locale.isRightToLeft ? .rightToLeft : .leftToRight)
    }
    
    private var chipViews: some View {
        ForEach(options) { option in
            LDSRCHFilterChip(
                label: option.title,
                isSelected: selectedOptions.contains(option.id),
                selectedColor: chipStyle.selectedColor,
                unselectedColor: chipStyle.unselectedColor,
                selectedTextColor: chipStyle.selectedTextColor,
                unselectedTextColor: chipStyle.unselectedTextColor,
                font: chipStyle.font,
                icon: chipStyle.icon,
                showCheckmark: chipStyle.showCheckmark
            ) {
                toggle(option)
            }
        }
    }
    
    private func toggle(_ option: LDSRCHChipOption) {
        if allowsMultipleSelection {
            if selectedOptions.contains(option.id) {
                selectedOptions.remove(option.id)
            } else {
                selectedOptions.insert(option.id)
            }
        } else {
            selectedOptions = [option.id]
        }
        onOptionTap?(option)
    }
}
