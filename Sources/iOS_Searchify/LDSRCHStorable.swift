//
//  LDSRCHStorable.swift
//  iOS_Searchify
//
//  Created by Bishoy Badie on 06/04/2025.
//


// LDSRCHStorable.swift
import Foundation

/// Protocol for items that can be stored and queried by the search component.
public protocol LDSRCHStorable: Identifiable {
    var title: String { get }
    var subtitle: String? { get }
    var metadata: [String: Any]? { get }
}
