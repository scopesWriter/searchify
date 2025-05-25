//
//  File.swift
//  iOS_Searchify
//
//  Created by Bishoy Badie on 29/04/2025.
//

import Foundation

// MARK: - Product

struct Product: LDSRCHStorable {
    let id = UUID()
    let title: String
    let subtitle: String?
    let price: Double
    let category: String
    let metadata: [String: Any]?
    let rating: Double? = nil
    let dateAdded: Date? = nil
    
    init(
        title: String,
        subtitle: String?,
        price: Double,
        category: String
    ) {
        self.title = title
        self.subtitle = subtitle
        self.price = price
        self.category = category
        metadata = ["category": category]
    }
}

// MARK: - Movie

struct Movie: LDSRCHStorable {
    let id = UUID()
    let title: String
    let subtitle: String?
    let rating: Int
    let metadata: [String: Any]?
    
    init(
        title: String,
        subtitle: String?,
        rating: Int,
        genre: String
    ) {
        self.title = title
        self.subtitle = subtitle
        self.rating = rating
        metadata = ["genre": genre]
    }
}

// Helpers
extension Collection {
    subscript(safe index: Index) -> Element? {
        indices.contains(index) ? self[index] : nil
    }
}
