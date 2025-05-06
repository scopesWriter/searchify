//
//  File.swift
//  iOS_Searchify
//
//  Created by Bishoy Badie on 06/05/2025.
//

import SwiftUI

// MARK: - Layout Options ✨

public struct ChipOption: Identifiable, Hashable {
    public let id: Int
    public let name: String
    public let title: String
    
    public init(id: Int, name: String, title: String) {
        self.id = id
        self.name = name
        self.title = title
    }
}

public enum ChipGroupStyle {
    case menu
    case carousel
    case bottomSheet
}

public struct LDSRCHFilterChipGroup: View {
    public let options: [ChipOption]
    @Binding public var selectedOptions: Set<Int>
    public var style: ChipGroupStyle
    public var title: String
    public var onOptionTap: ((ChipOption) -> Void)?
    
    public init(
        title: String,
        options: [ChipOption],
        selectedOptions: Binding<Set<Int>>,
        style: ChipGroupStyle = .carousel,
        onOptionTap: ((ChipOption) -> Void)? = nil
    ) {
        self.title = title
        self.options = options
        _selectedOptions = selectedOptions
        self.style = style
        self.onOptionTap = onOptionTap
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
                    if !title.isEmpty {
                        Text(title)
                            .font(.headline)
                            .padding(.bottom, 4)
                    }
                    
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
    }
    
    private var chipViews: some View {
        ForEach(options) { option in
            LDSRCHFilterChip(
                label: option.title,
                isSelected: selectedOptions.contains(option.id)
            ) {
                toggle(option)
            }
        }
    }
    
    private func toggle(_ option: ChipOption) {
        if selectedOptions.contains(option.id) {
            selectedOptions.remove(option.id)
        } else {
            selectedOptions.insert(option.id)
        }
        onOptionTap?(option)
    }
}
