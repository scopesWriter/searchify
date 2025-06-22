//
//  File.swift
//  iOS_Searchify
//
//  Created by Bishoy Badie on 14/04/2025.
//

// UI Components
import SwiftUI

@available(iOS 16.0, *)
public struct LDSRCHResultList<Result: LDSRCHStorable>: View {
    public let results: [Result]
    public var titleFont: Font
    public var subtitleFont: Font
    public var subtitleColor: Color
    public var rowSpacing: CGFloat
    public var listBackground: Color?
    public var isRTL: Bool

    public init(
        results: [Result],
        titleFont: Font = .headline,
        subtitleFont: Font = .subheadline,
        subtitleColor: Color = .gray,
        rowSpacing: CGFloat = 8,
        listBackground: Color? = nil,
        isRTL: Bool = true
    ) {
        self.results = results
        self.titleFont = titleFont
        self.subtitleFont = subtitleFont
        self.subtitleColor = subtitleColor
        self.rowSpacing = rowSpacing
        self.listBackground = listBackground
        self.isRTL = isRTL
    }

    public var body: some View {
        List(results) { item in
            VStack(alignment: .leading, spacing: rowSpacing) {
                Text(item.title).font(titleFont)
                    .dynamicTypeSize(.xSmall ... .accessibility1)
                if let subtitle = item.subtitle {
                    Text(subtitle).font(subtitleFont).foregroundColor(subtitleColor)
                        .dynamicTypeSize(.xSmall ... .accessibility1)
                }
            }
        }
        .scrollContentBackground(.hidden) // Hides default background
        .background(listBackground ?? Color.white)
        .dynamicTypeSize(.xSmall ... .accessibility1)
        .environment(\.layoutDirection, Locale.isRightToLeft ? .rightToLeft : .leftToRight)
    }
}

