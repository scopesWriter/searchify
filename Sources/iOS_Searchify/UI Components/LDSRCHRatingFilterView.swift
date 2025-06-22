//
//  File.swift
//  iOS_Searchify
//
//  Created by Bishoy Badie on 06/05/2025.
//

import SwiftUI

struct RatingOption: Identifiable, Equatable {
    var id: Int // Backend-provided ID
    var name: String // Display label e.g., "4+ stars"
    var value: Int // 1...5 value
}

// MARK: - View

struct LDSRCHRatingFilterView: View {
    public let title: String
    @Binding public var selectedOption: RatingOption?
    public let options: [RatingOption]
    public var isRTL: Bool
    
    public init(
        title: String,
        selectedOption: Binding<RatingOption?>,
        options: [RatingOption],
        isRTL: Bool = true
    ) {
        self.title = title
        _selectedOption = selectedOption
        self.options = options
        self.isRTL = isRTL
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.headline)
                .padding(.horizontal)
                .dynamicTypeSize(.xSmall ... .accessibility1)
            
            ForEach(options) { option in
                Button(action: {
                    selectedOption = option
                }) {
                    HStack {
                        HStack(spacing: 2) {
                            ForEach(1 ... 5, id: \.self) { i in
                                Image(systemName: i <= option.id ? "star.fill" : "star")
                                    .foregroundColor(i <= option.id ? .yellow : .gray.opacity(0.3))
                                    .dynamicTypeSize(.xSmall ... .accessibility1)
                            }
                            Text("& up")
                                .font(.subheadline)
                                .foregroundColor(.primary)
                                .dynamicTypeSize(.xSmall ... .accessibility1)
                        }
                        Spacer()
                        Image(systemName: selectedOption?.id == option.id ? "largecircle.fill.circle" : "circle")
                            .foregroundColor(selectedOption?.id == option.id ? .yellow : .gray)
                            .dynamicTypeSize(.xSmall ... .accessibility1)
                    }
                    .padding(.horizontal)
                }
            }
        }
        .padding(.horizontal)
        .environment(\.layoutDirection, Locale.isRightToLeft ? .rightToLeft : .leftToRight)
    }
}
