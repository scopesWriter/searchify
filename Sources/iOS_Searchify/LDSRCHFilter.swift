//
//  LDSRCHFilter.swift
//  iOS_Searchify
//
//  Created by Bishoy Badie on 06/04/2025.
//

// LDSRCHFilter.swift
import Foundation

/// Represents a single filter that can be applied to the data set.
public struct LDSRCHFilter: Hashable {
    public let key: String
    public let value: String
    
    public init(key: String, value: String) {
        self.key = key
        self.value = value
    }
}
