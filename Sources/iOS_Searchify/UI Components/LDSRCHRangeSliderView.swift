//
//  File.swift
//  iOS_Searchify
//
//  Created by Bishoy Badie on 06/05/2025.
//

import SwiftUI

struct LDSRCHRangeSliderView: View {
    @Binding var range: ClosedRange<Double>
    var bounds: ClosedRange<Double> = 0 ... 1000
    
    var body: some View {
        GeometryReader { geo in
            let sliderWidth = geo.size.width
            let lowerThumbX = sliderWidth * CGFloat((range.lowerBound - bounds.lowerBound) / (bounds.upperBound - bounds.lowerBound))
            let upperThumbX = sliderWidth * CGFloat((range.upperBound - bounds.lowerBound) / (bounds.upperBound - bounds.lowerBound))
            
            ZStack(alignment: .leading) {
                // Inactive track
                Capsule()
                    .fill(Color.gray.opacity(0.2))
                    .frame(height: 4)
                
                // Active track
                Capsule()
                    .fill(Color.black)
                    .frame(width: upperThumbX - lowerThumbX, height: 4)
                    .offset(x: lowerThumbX)
                
                // Lower Thumb
                Circle()
                    .fill(Color.black)
                    .frame(width: 20, height: 20)
                    .shadow(radius: 1)
                    .offset(x: lowerThumbX - 10)
                    .gesture(
                        DragGesture()
                            .onChanged { value in
                                let newLower = Double(value.location.x / sliderWidth) * (bounds.upperBound - bounds.lowerBound) + bounds.lowerBound
                                range = max(bounds.lowerBound, min(newLower, range.upperBound - 1)) ... range.upperBound
                            }
                    )
                
                // Upper Thumb
                Circle()
                    .fill(Color.black)
                    .frame(width: 20, height: 20)
                    .shadow(radius: 1)
                    .offset(x: upperThumbX - 10)
                    .gesture(
                        DragGesture()
                            .onChanged { value in
                                let newUpper = Double(value.location.x / sliderWidth) * (bounds.upperBound - bounds.lowerBound) + bounds.lowerBound
                                range = range.lowerBound ... min(bounds.upperBound, max(newUpper, range.lowerBound + 1))
                            }
                    )
            }
        }
        .frame(height: 44)
    }
}
