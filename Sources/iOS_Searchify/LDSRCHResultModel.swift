//
//  LDSRCHResultModel.swift
//  iOS_Searchify
//
//  Created by Bishoy Badie on 06/04/2025.
//

import Foundation

public struct LDSRCHResultModel: LDSRCHStorable, Identifiable, Codable {
    public let id: UUID
    public let title: String
    public let subtitle: String?
    public let price: Double?
    public let codableMetadata: [String: AnyCodable]?
    
    public init(
        id: UUID = UUID(),
        title: String,
        subtitle: String? = nil,
        price: Double? = nil,
        metadata: [String: AnyCodable]? = nil
    ) {
        self.id = id
        self.title = title
        self.subtitle = subtitle
        self.price = price
        codableMetadata = metadata
    }
    
    /// Conforming to LDSRCHStorable's required metadata
    public var metadata: [String: Any]? {
        codableMetadata?.mapValues { $0.value }
    }
}
