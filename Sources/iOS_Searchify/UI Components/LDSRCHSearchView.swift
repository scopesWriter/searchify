//
//  File.swift
//  iOS_Searchify
//
//  Created by Bishoy Badie on 06/05/2025.
//

import SwiftUI

public struct LDSRCHView: View {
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
    
    // MARK: - RTL Layout
    
    public var isRTL: Bool
    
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
        recentListItemDeleteTint: Color = .red,
        isRTL: Bool = true
    ) {
        _searchText = searchText
        self.onSearchSubmit = onSearchSubmit
        
        self.searchBarPlaceholder = searchBarPlaceholder
        self.searchBarBackgroundColor = searchBarBackgroundColor
        self.searchBarCornerRadius = searchBarCornerRadius
        self.searchBarIconColor = searchBarIconColor
        self.searchBarTextColor = searchBarTextColor
        self.searchBarFont = searchBarFont
        self.searchBarPadding = searchBarPadding
        self.searchBarPlaceholderBackgroundColor = searchBarPlaceholderBackgroundColor
        
        self.recentListMaxKeys = recentListMaxKeys
        self.recentListShowClearButton = recentListShowClearButton
        self.recentListFont = recentListFont
        self.recentListHeaderColor = recentListHeaderColor
        self.recentListTextColor = recentListTextColor
        self.recentListClearButtonColor = recentListClearButtonColor
        self.recentListItemDeleteIcon = recentListItemDeleteIcon
        self.recentListItemDeleteTint = recentListItemDeleteTint
        
        self.isRTL = isRTL
    }
    
    // MARK: - Body
    
    public var body: some View {
        VStack(spacing: 12) {
            ZStack(alignment: .trailing) {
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
                    },
                    isRTL: isRTL
                )
                .focused($isSearchFocused)
                
                if !searchText.isEmpty {
                    Button(action: {
                        searchText = ""
                    }) {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(.gray)
                            .padding(.trailing, 20)
                            .dynamicTypeSize(.xSmall ... .accessibility1)
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
            
            LDSRCHRecentSearchList(
                storageKey: "recent_searches",
                maxStoredKeys: recentListMaxKeys,
                showClearButton: recentListShowClearButton,
                font: recentListFont,
                headerColor: recentListHeaderColor,
                textColor: recentListTextColor,
                clearButtonColor: recentListClearButtonColor,
                itemDeleteIcon: recentListItemDeleteIcon,
                itemDeleteTint: recentListItemDeleteTint,
                isRTL: isRTL,
                onSelect: { term in
                    searchText = term
                    onSearchSubmit(term)
                }
            )
        }
        .padding()
        .background(
            Color.clear
                .contentShape(Rectangle())
                .onTapGesture {
                    isSearchFocused = false
                }
        )
        .ignoresSafeArea(.keyboard)
        .onAppear {
            isSearchFocused = true
        }
        .environment(\.layoutDirection, Locale.isRightToLeft ? .rightToLeft : .leftToRight)
    }
}
