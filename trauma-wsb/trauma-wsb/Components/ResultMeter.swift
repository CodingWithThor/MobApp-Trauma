//
//  ResultMeter.swift
//  trauma
//
//  Created by Marcin Klisz on 22/05/2025.
//

import SwiftUI

struct ResultMeter: View {
    let possibility: SectionResult.TraumaPossibility

    var body: some View {
            HStack(spacing: 0) {
                ZStack {
                    Rectangle()
                        .foregroundStyle(Color.lowScore)
                    if possibility == .low {
                        pointer
                    }
                }
                ZStack {
                    Rectangle()
                        .foregroundStyle(Color.mediumScore)
                    if possibility == .medium {
                        pointer
                    }
                }
                ZStack {
                    Rectangle()
                        .foregroundStyle(Color.highScore)
                    if possibility == .high {
                        pointer
                    }
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 5))
            .overlay {
                RoundedRectangle(cornerRadius: 5)
                    .stroke(Color.border, lineWidth: 1)
            }
            .frame(height: 20)
    }

    var pointer: some View {
        VStack(spacing: 0) {
            Spacer()
            Pointer()
                .frame(width: 12, height: 12)
                .foregroundStyle(Color.black)
        }
    }

    struct Pointer: Shape {
        func path(in rect: CGRect) -> Path {
                var path = Path()
                path.move(to: CGPoint(x: rect.midX, y: rect.minY))
                path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
                path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY))
                path.closeSubpath()
                return path
            }
    }
}

#Preview {
    ResultMeter(possibility: .high)
        .padding()
}
