//
//  LDSRCTemplate2.swift
//  iOS_Searchify
//
//  Created by Bishoy Badie on 29/04/2025.
//

import Combine
import Foundation

protocol SearchableItem {
    var sortableOption: String { get }
}

final class DemoSearchViewModel: ObservableObject {
    enum Route: Hashable {
        case recentSearches
    }
    
    @Published var query: String = ""
    @Published var selectedSortIndex: Int? = nil
    @Published var results: [Product] = []
    @Published var recentSearches: [String] = []
    @Published var isShowingRecentSearches: Bool = false
    @Published var route: Route?
    
    private(set) var sortOptions: [(String, LDSRCHSortingOption)] = []
    private var engine: LDSRCHEngine<Product>
    
    private let recentSearchKey = "recent_searches"
    public var maxRecentSearches: Int = 10
    
    init(maxRecentSearches: Int = 10) {
        self.maxRecentSearches = maxRecentSearches
        
        let items: [Product] = [
            Product(title: "iPhone", subtitle: "Gadget", price: 999.0, category: "Tech"),
            Product(title: "Banana", subtitle: "Fruit", price: 79.0, category: "Food"),
            Product(title: "Inception", subtitle: "Sci-Fi", price: 908.2, category: "Thriller"),
            Product(title: "The Room", subtitle: "Drama?", price: 22.9, category: "Cult"),
            Product(title: "The Beyoun", subtitle: "Solutions", price: 23.11, category: "Company"),
            Product(title: "Areeb", subtitle: "Solutions", price: 17.2, category: "Company"),
            Product(title: "Apple", subtitle: "Fruit", price: 26.3, category: "Food"),
            Product(title: "Watermelon", subtitle: "Fruit", price: 20.44, category: "Food"),
            Product(title: "Water", subtitle: "Liquid", price: 2.98, category: "Liquid"),
            Product(title: "Basteramy", subtitle: "Meat", price: 55.7, category: "Food"),
        ]
        
        engine = LDSRCHEngine(data: items)
        
        sortOptions = [
            ("Title A–Z 🔤", .ascending { lhs, rhs in
                guard let l = lhs as? Product, let r = rhs as? Product else { return false }
                return l.title.localizedCompare(r.title) == .orderedAscending
            }),
            ("Price Low–High ⬆️", .ascending { lhs, rhs in
                guard let l = lhs as? Product, let r = rhs as? Product else { return false }
                return l.price < r.price
            }),
            ("Price High–Low ⬇️", .descending { lhs, rhs in
                guard let l = lhs as? Product, let r = rhs as? Product else { return false }
                return l.price < r.price
            }),
            ("Rating High–Low ⭐️", .descending { lhs, rhs in
                guard let l = lhs as? Product, let r = rhs as? Product else { return false }
                return (l.rating ?? 0) > (r.rating ?? 0) // Assuming Product has a 'rating'
            }),
            ("Most Recent 🕒", .descending { lhs, rhs in
                guard let l = lhs as? Product, let r = rhs as? Product else { return false }
                return (l.dateAdded ?? Date.distantPast) > (r.dateAdded ?? Date.distantPast) // Assuming Product has a 'dateAdded'
            }),
        ]
        
        results = engine.results
        loadRecentSearches()
    }
    
    func resetFilters() {
        query = ""
        selectedSortIndex = nil
        engine.reset()
        results = engine.results
    }
    
    func resetToDefault() {
        engine.reset()
        results = engine.results
    }
    
    func applySelectedSort() {
        guard let selectedIndex = selectedSortIndex, sortOptions.indices.contains(selectedIndex) else {
            resetToDefault()
            return
        }
        engine.sort(by: sortOptions[selectedIndex].1)
        results = engine.results
    }
    
    func performSearch() {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        
        if trimmed.isEmpty {
            // No query: don't reset engine blindly
            results = engine.results
        } else {
            engine.search(query: trimmed)
            results = engine.results
        }
    }
    
    private func saveRecentSearch(_ search: String) {
        let trimmed = search.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        
        var recent = UserDefaults.standard.stringArray(forKey: recentSearchKey) ?? []
        if recent.contains(where: { $0.caseInsensitiveCompare(trimmed) == .orderedSame }) {
            return
        }
        
        recent.insert(trimmed, at: 0)
        recent = Array(recent.prefix(maxRecentSearches))
        UserDefaults.standard.setValue(recent, forKey: recentSearchKey)
        recentSearches = recent
    }
    
    private func loadRecentSearches() {
        recentSearches = UserDefaults.standard.stringArray(forKey: recentSearchKey) ?? []
    }
    
    func selectRecentSearch(_ text: String) {
        query = text
        isShowingRecentSearches = false
    }
    
    private var cancellables = Set<AnyCancellable>()
}
