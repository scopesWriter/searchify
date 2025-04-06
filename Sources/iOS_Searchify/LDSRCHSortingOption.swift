//
//  LDSRCHSortingOption.swift
//  iOS_Searchify
//
//  Created by Bishoy Badie on 06/04/2025.
//

// LDSRCHSortingOption.swift
import Foundation

/// Represents a sorting option for the search result.
public enum LDSRCHSortingOption {
    case ascending((any LDSRCHStorable, any LDSRCHStorable) -> Bool)
    case descending((any LDSRCHStorable, any LDSRCHStorable) -> Bool)
}
