//
//  File.swift
//  iOS_Searchify
//
//  Created by Bishoy Badie on 29/04/2025.
//

import SwiftUI

@available(iOS 16.0, *)
struct DemoView<T: LDSRCHStorable>: View {
    // MARK: - Properties
    
    @ObservedObject var viewModel: DemoSearchViewModel<T>
    @State private var navigationPath = NavigationPath()
    var isRTL: Bool = true
    
    // MARK: - Layout Components
    
    var body: some View {
        NavigationStack(path: $navigationPath) {
            VStack(alignment: .leading, spacing: 16) {
                // MARK: - Search Bar
                
                HomeView(viewModel: viewModel, searchText: $viewModel.query, isRTL: isRTL)
                    .frame(height: 60)
                
                // MARK: - Filter Chips
                
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(Array(viewModel.sortOptions.enumerated()), id: \.offset) { index, option in
                            LDSRCHFilterChip(
                                label: option.0,
                                isSelected: viewModel.selectedSortIndex == index,
                                selectedColor: .blue,
                                unselectedColor: .gray.opacity(0.2),
                                selectedTextColor: .white,
                                unselectedTextColor: .primary,
                                font: .subheadline,
                                isRTL: isRTL
                            ) {
                                if viewModel.selectedSortIndex == index {
                                    // If already selected → de-select
                                    viewModel.selectedSortIndex = nil
                                    viewModel.resetToDefault()
                                } else {
                                    // If different chip → select it
                                    viewModel.selectedSortIndex = index
                                    viewModel.applySelectedSort()
                                }
                                viewModel.applyFilters()
                            }
                        }
                    }
                    .padding(.horizontal)
                }
                
                // Category Filter Chips
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        ForEach(viewModel.categories, id: \.self) { category in
                            LDSRCHFilterChip(
                                label: category,
                                isSelected: viewModel.selectedCategory == category || (category == "All" && viewModel.selectedCategory == nil),
                                isRTL: isRTL
                            ) {
                                viewModel.selectedCategory = (category == "All" ? nil : category)
                                viewModel.applyFilters()
                            }
                        }
                    }
                    .padding(.horizontal)
                }
                
                // MARK: - Divider
                
                Rectangle()
                    .fill(Color.gray.opacity(0.5))
                    .frame(height: 1) // Line thickness
                    .padding(.vertical, 4) // Space above and below the line
                
                // MARK: - Search Results
                
                LDSRCHResultList(results: viewModel.results, isRTL: isRTL)
                
                Spacer()
            }
            .navigationTitle("Search Demo")
        }
    }
}

public struct HomeView<T: LDSRCHStorable>: View {
    @ObservedObject var viewModel: DemoSearchViewModel<T>
    @Binding var searchText: String
    @State private var navigateToSearch = false
    var isRTL: Bool = true
    
    public var body: some View {
        NavigationView {
            VStack {
                HStack(spacing: 8) {
                    // Three Dots Button - Converted into Menu
                    Menu {
                        Button(role: .destructive, action: {
                            viewModel.resetFilters()
                        }) {
                            Label("Reset All", systemImage: "line.3.horizontal.decrease.circle")
                        }
                    } label: {
                        Image(systemName: "ellipsis")
                            .foregroundColor(.primary)
                            .padding(.horizontal, 8)
                    }
                    
                    // Search Field (Fake until clicked)
                    Text(searchText.isEmpty ? "Search something..." : searchText)
                        .foregroundColor(searchText.isEmpty ? .gray : .primary)
                        .font(.body)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .frame(height: 40)
                        .padding(.horizontal, 8)
                        .background(
                            Color(.systemGray6)
                                .cornerRadius(8)
                                .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)
                        )
                        .onTapGesture {
                            navigateToSearch = true
                        }
                    
                    // Search Button
                    Button(action: {
                        navigateToSearch = true
                    }) {
                        Image(systemName: "magnifyingglass")
                            .foregroundColor(.primary)
                            .frame(width: 40, height: 40)
                    }
                }
                .padding()
                
                NavigationLink(
                    destination: LDSRCHView(
                        searchText: $searchText,
                        onSearchSubmit: { term in
                            searchText = term
                            navigateToSearch = false
                            viewModel.query = term
                            viewModel.performSearch()
                        },
                        searchBarPlaceholder: "Search something...",
                        searchBarBackgroundColor: .gray,
                        searchBarTextColor: .black,
                        searchBarPlaceholderBackgroundColor: .indigo,
                        recentListHeaderColor: .red,
                        recentListTextColor: .brown,
                        recentListItemDeleteTint: .yellow,
                        isRTL: isRTL
                    ),
                    isActive: $navigateToSearch
                ) {
                    EmptyView()
                }
                .hidden()
            }
        }
    }
}
