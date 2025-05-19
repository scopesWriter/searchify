//
//  File.swift
//  iOS_Searchify
//
//  Created by Bishoy Badie on 06/05/2025.
//

import SwiftUI

struct RatingOption: Identifiable, Equatable {
    var id: Int           // Backend-provided ID
    var name: String      // Display label e.g., "4+ stars"
    var value: Int        // 1...5 value
}

// MARK: - View
struct RatingFilterView: View {
    var title: String = "Customer Review"
    @Binding var selectedOption: RatingOption?

    let options: [RatingOption] = (1 ... 5).reversed().map {
        RatingOption(id: $0, name: "\($0)+ stars", value: $0)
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
    }
}


// MARK: - Usage Example

// @State private var selectedRatingOption: RatingOption?
//
// RatingFilterView(title: "Rating Filter", selectedOption: $selectedRatingOption)

// MARK: - Example of extracting data to send to backend

// if let selected = selectedRatingOption {
//     let idToSend = selected.id         // e.g. 4
//     let nameToSend = selected.name     // "4+ stars"
//     let valueToSend = selected.value   // 4
//     print("Sending to backend: ID=\(idToSend), Name=\(nameToSend), Value=\(valueToSend)")
// }



