//
//  File.swift
//  iOS_Searchify
//
//  Created by Bishoy Badie on 06/05/2025.
//

import SwiftUI

public struct LDSRCHSearchView: View {
    // MARK: - Binding

    @Binding var searchText: String
    @FocusState private var isSearchFocused: Bool

    // MARK: - Callbacks

    public var onSearchSubmit: (String) -> Void

    // MARK: - Search Bar Styling

    public var searchBarPlaceholder: String
    public var searchBarBackgroundColor: Color
    public var searchBarCornerRadius: CGFloat
    public var searchBarIconColor: Color
    public var searchBarTextColor: Color
    public var searchBarFont: Font
    public var searchBarPadding: EdgeInsets
    public var searchBarPlaceholderBackgroundColor: Color

    // MARK: - Recent List Styling

    public var recentListMaxKeys: Int
    public var recentListShowClearButton: Bool
    public var recentListFont: Font
    public var recentListHeaderColor: Color
    public var recentListTextColor: Color
    public var recentListClearButtonColor: Color
    public var recentListItemDeleteIcon: String
    public var recentListItemDeleteTint: Color

    // MARK: - Init

    public init(
        searchText: Binding<String>,
        onSearchSubmit: @escaping (String) -> Void,

        // Search Bar Defaults
        searchBarPlaceholder: String = "Search",
        searchBarBackgroundColor: Color = Color(.systemGray6),
        searchBarCornerRadius: CGFloat = 8,
        searchBarIconColor: Color = .gray,
        searchBarTextColor: Color = .primary,
        searchBarFont: Font = .body,
        searchBarPadding: EdgeInsets = EdgeInsets(top: 8, leading: 8, bottom: 8, trailing: 8),
        searchBarPlaceholderBackgroundColor: Color = .clear,

        // Recent List Defaults
        recentListMaxKeys: Int = 10,
        recentListShowClearButton: Bool = true,
        recentListFont: Font = .body,
        recentListHeaderColor: Color = .primary,
        recentListTextColor: Color = .primary,
        recentListClearButtonColor: Color = .red,
        recentListItemDeleteIcon: String = "xmark.circle.fill",
        recentListItemDeleteTint: Color = .red
    ) {
        _searchText = searchText
        self.onSearchSubmit = onSearchSubmit

        // Assign Search Bar Styles
        self.searchBarPlaceholder = searchBarPlaceholder
        self.searchBarBackgroundColor = searchBarBackgroundColor
        self.searchBarCornerRadius = searchBarCornerRadius
        self.searchBarIconColor = searchBarIconColor
        self.searchBarTextColor = searchBarTextColor
        self.searchBarFont = searchBarFont
        self.searchBarPadding = searchBarPadding
        self.searchBarPlaceholderBackgroundColor = searchBarPlaceholderBackgroundColor

        // Assign Recent List Styles
        self.recentListMaxKeys = recentListMaxKeys
        self.recentListShowClearButton = recentListShowClearButton
        self.recentListFont = recentListFont
        self.recentListHeaderColor = recentListHeaderColor
        self.recentListTextColor = recentListTextColor
        self.recentListClearButtonColor = recentListClearButtonColor
        self.recentListItemDeleteIcon = recentListItemDeleteIcon
        self.recentListItemDeleteTint = recentListItemDeleteTint
    }

    // MARK: - Body

    public var body: some View {
        ZStack {
            // 1. A background layer to catch taps
            Color.clear
                .contentShape(Rectangle()) // Ensure the area is tappable
                .onTapGesture {
                    UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
                }

            // 2. Foreground content
            VStack {
                LDSRCHSearchBar(
                    text: $searchText,
                    placeholder: searchBarPlaceholder,
                    backgroundColor: searchBarBackgroundColor,
                    cornerRadius: searchBarCornerRadius,
                    iconColor: searchBarIconColor,
                    textColor: searchBarTextColor,
                    font: searchBarFont,
                    padding: searchBarPadding,
                    placeholderBackgroundColor: searchBarPlaceholderBackgroundColor,
                    onSearch: {
                        onSearchSubmit(searchText)
                    }
                )
                .focused($isSearchFocused)

                LDSRCHRecentSearchList(
                    maxStoredKeys: recentListMaxKeys,
                    showClearButton: recentListShowClearButton,
                    font: recentListFont,
                    headerColor: recentListHeaderColor,
                    textColor: recentListTextColor,
                    clearButtonColor: recentListClearButtonColor,
                    itemDeleteIcon: recentListItemDeleteIcon,
                    itemDeleteTint: recentListItemDeleteTint,
                    onSelect: { term in
                        searchText = term
                        onSearchSubmit(term)
                    }
                )
            }
        }
        .onAppear {
            isSearchFocused = true
        }
    }
}

// public struct LDSRCHSearchView: View {
//    // MARK: - Binding
//
//    @Binding var searchText: String
//    @FocusState private var isSearchFocused: Bool
//
//    // MARK: - Callbacks
//
//    public var onSearchSubmit: (String) -> Void
//
//    // MARK: - Search Bar Styling
//
//    public var searchBarPlaceholder: String
//    public var searchBarBackgroundColor: Color
//    public var searchBarCornerRadius: CGFloat
//    public var searchBarIconColor: Color
//    public var searchBarTextColor: Color
//    public var searchBarFont: Font
//    public var searchBarPadding: EdgeInsets
//    public var searchBarPlaceholderBackgroundColor: Color
//
//    // MARK: - Recent List Styling
//
//    public var recentListMaxKeys: Int
//    public var recentListShowClearButton: Bool
//    public var recentListFont: Font
//    public var recentListHeaderColor: Color
//    public var recentListTextColor: Color
//    public var recentListClearButtonColor: Color
//    public var recentListItemDeleteIcon: String
//    public var recentListItemDeleteTint: Color
//
//    // MARK: - Init
//
//    public init(
//        searchText: Binding<String>,
//        onSearchSubmit: @escaping (String) -> Void,
//
//        // Search Bar Defaults
//        searchBarPlaceholder: String = "Search",
//        searchBarBackgroundColor: Color = Color(.systemGray6),
//        searchBarCornerRadius: CGFloat = 8,
//        searchBarIconColor: Color = .gray,
//        searchBarTextColor: Color = .primary,
//        searchBarFont: Font = .body,
//        searchBarPadding: EdgeInsets = EdgeInsets(top: 8, leading: 8, bottom: 8, trailing: 8),
//        searchBarPlaceholderBackgroundColor: Color = .clear,
//
//        // Recent List Defaults
//        recentListMaxKeys: Int = 10,
//        recentListShowClearButton: Bool = true,
//        recentListFont: Font = .body,
//        recentListHeaderColor: Color = .primary,
//        recentListTextColor: Color = .primary,
//        recentListClearButtonColor: Color = .red,
//        recentListItemDeleteIcon: String = "xmark.circle.fill",
//        recentListItemDeleteTint: Color = .red
//    ) {
//        _searchText = searchText
//        self.onSearchSubmit = onSearchSubmit
//
//        // Assign Search Bar Styles
//        self.searchBarPlaceholder = searchBarPlaceholder
//        self.searchBarBackgroundColor = searchBarBackgroundColor
//        self.searchBarCornerRadius = searchBarCornerRadius
//        self.searchBarIconColor = searchBarIconColor
//        self.searchBarTextColor = searchBarTextColor
//        self.searchBarFont = searchBarFont
//        self.searchBarPadding = searchBarPadding
//        self.searchBarPlaceholderBackgroundColor = searchBarPlaceholderBackgroundColor
//
//        // Assign Recent List Styles
//        self.recentListMaxKeys = recentListMaxKeys
//        self.recentListShowClearButton = recentListShowClearButton
//        self.recentListFont = recentListFont
//        self.recentListHeaderColor = recentListHeaderColor
//        self.recentListTextColor = recentListTextColor
//        self.recentListClearButtonColor = recentListClearButtonColor
//        self.recentListItemDeleteIcon = recentListItemDeleteIcon
//        self.recentListItemDeleteTint = recentListItemDeleteTint
//    }
//
//    // MARK: - Body
//
//    public var body: some View {
//        VStack {
//            LDSRCHSearchBar(
//                text: $searchText,
//                placeholder: searchBarPlaceholder,
//                backgroundColor: searchBarBackgroundColor,
//                cornerRadius: searchBarCornerRadius,
//                iconColor: searchBarIconColor,
//                textColor: searchBarTextColor,
//                font: searchBarFont,
//                padding: searchBarPadding,
//                placeholderBackgroundColor: searchBarPlaceholderBackgroundColor,
//                onSearch: {
//                    onSearchSubmit(searchText)
//                }
//            )
//            .focused($isSearchFocused)
//
//            LDSRCHRecentSearchList(
//                maxStoredKeys: recentListMaxKeys,
//                showClearButton: recentListShowClearButton,
//                font: recentListFont,
//                headerColor: recentListHeaderColor,
//                textColor: recentListTextColor,
//                clearButtonColor: recentListClearButtonColor,
//                itemDeleteIcon: recentListItemDeleteIcon,
//                itemDeleteTint: recentListItemDeleteTint,
//                onSelect: { term in
//                    searchText = term
//                    onSearchSubmit(term)
//                }
//            )
//        }
//        .onAppear {
//            isSearchFocused = true
//        }
//    }
// }
//
