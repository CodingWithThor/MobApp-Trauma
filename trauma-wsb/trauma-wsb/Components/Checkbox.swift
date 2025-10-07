//
//  Checkbox.swift
//  trauma-wsb
//
//  Created by Marcin Klisz on 16/12/2024.
//

import SwiftUI

struct Checkbox: View {

    init(isOn: Binding<Bool>, label: String, highlightColor: Color = .black, unselectedColor: Color = .gray) {
        self._isOn = isOn
        self.label = label
        self.highlightColor = highlightColor
        self.unselectedColor = unselectedColor
    }

    @Binding var isOn: Bool
    var label: String
    let highlightColor: Color
    let unselectedColor: Color

    var body: some View {
        HStack(spacing: 4) {
            ZStack {
                Rectangle()
                    .foregroundStyle(.white)
                    .border( isOn ? highlightColor : unselectedColor)
                Image(systemName: "xmark")
                    .resizable()
                    .scaledToFit()
                    .foregroundStyle( isOn ? highlightColor : unselectedColor)
                    .padding(isOn ? 2 : 5)
            }
            .adjustSizeToDynamicType(minWidth: 16, minHeight: 16, idealWidth: 24, idealHeight: 24)
            Text(label)
                .font(.title3)
        }
        .foregroundStyle( isOn ? highlightColor : unselectedColor)
        .onTapGesture {
            withAnimation {
                isOn.toggle()
            }
        }
        .padding(4)
        .accessibilityElement(children: .combine)
        .accessibilityLabel(LocalizedStringKey(label))
        .accessibilityValue(isOn ? "Checked" : "Unchecked")
        .accessibilityIdentifier("checkbox")
    }
}


#Preview {
    @Previewable @State var isOn: Bool = false
    Checkbox(isOn: $isOn, label: "Fixture text")
}
