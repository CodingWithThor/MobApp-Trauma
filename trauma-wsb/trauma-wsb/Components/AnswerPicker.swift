//
//  Picker.swift
//  trauma
//
//  Created by Marcin Klisz on 24/05/2025.
//

import Foundation
import SwiftUI

struct AnswerPicker: View {
    @Binding var selection: Int?
    let answers: [String]
    let cornerRadius: CGFloat
    @ScaledMetric private var pickerHeight = 58

    var body: some View {
        HStack(spacing: 0) {
            ForEach(answers.indices) { index in
                getAnswerLabel(index)
            }
        }
        .overlay {
            RoundedRectangle(cornerRadius: 15).stroke(Color.gray, lineWidth: 1)
        }
    }

    @ViewBuilder
    private func getAnswerLabel(_ index: Int) -> some View {
        ZStack {
            HStack(spacing: 0) {
                if index == answers.indices.first {
                    OneSidedRoundedRectangle(
                        cornerRadius: cornerRadius, roundedSide: .left
                    )
                    .foregroundStyle(
                        selection == index ? Color.accentColor : Color.clear)
                } else if index == answers.indices.last {
                    OneSidedRoundedRectangle(
                        cornerRadius: cornerRadius, roundedSide: .right
                    )
                    .foregroundStyle(
                        selection == index ? Color.accentColor : Color.clear)
                } else {
                    Rectangle()
                        .foregroundStyle(
                            selection == index ? Color.accentColor : Color.clear
                        )
                }
                if index != answers.indices.last {
                    Rectangle()
                        .frame(width: 1)
                        .border(Color.border, width: 1)
                }
            }
            Text(index.description)
                .font(.title)
                .bold()
        }
        .frame(height: pickerHeight)
        .contentShape(Rectangle())
        .onTapGesture {
            withAnimation {
                selection = index
            }
        }
    }
}

#Preview {
    @Previewable @State var selection: Int?
    AnswerPicker(
        selection: $selection,
        answers: [
            "Fixture answer 1", "Fixture answer 2", "Fixture answer 3",
            "Fixture answer 4", "Fixture answer 5", "Fixture answer 6",
            "Fixture answer 6", "Fixture answer 5", "Fixture answer 5"
        ],
        cornerRadius: 15
    )
    .padding()
}
