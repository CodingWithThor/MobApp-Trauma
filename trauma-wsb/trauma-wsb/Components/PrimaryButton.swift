//
//  PrimaryButton.swift
//  trauma-wsb
//
//  Created by Marcin Klisz on 25/01/2025.
//

import SwiftUI

struct PrimaryButton: View {
    let title: String
    let image: Image?
    let action: () -> Void

    init(_ title: String, image: Image? = nil, action: @escaping () -> Void) {
        self.title = title
        self.action = action
        self.image = image
    }

    var body: some View {
        SwiftUI.Button(action: action) {
            HStack(spacing: 8) {
                Spacer()
                image
                Text(title.localized())
                    .font(.title2)
                Spacer()
            }
            .bold()
            .padding([.bottom, .top], 8)
            .padding([.leading, .trailing], 12)
            .clipShape(.buttonBorder)
            .contentShape(Rectangle())
        }
        .buttonStyle(.borderedProminent)
    }
}

struct PrimaryButtonStyle: ButtonStyle {
    @Environment(\.isEnabled) private var isEnabled
    func makeBody(configuration: Configuration) -> some View {
        HStack {
            Spacer()
            configuration.label
            Spacer()
        }
            .foregroundStyle(Color.white)
            .bold()
            .font(.title2)
            .padding([.bottom, .top], 12)
            .padding([.leading, .trailing], 12)
            .background(isEnabled ? Color.accent: Color.border)
            .clipShape(.buttonBorder)
    }
}

struct IconButton: View {
    let systemName: String
    let iconColor: Color
    let backgroundColor: Color
    let action: () -> Void
    let fullWidth: Bool

    init(systemName: String,
         iconColor: Color = .white,
         backgroundColor: Color = .accentColor,
         fullWidth: Bool = false,
         action: @escaping () -> Void) {
        self.systemName = systemName
        self.iconColor = iconColor
        self.backgroundColor = backgroundColor
        self.action = action
        self.fullWidth = fullWidth
    }

    var body: some View {
        Button {
            action()
        } label: {
            HStack {
                if fullWidth {
                    Spacer()
                    Image(systemName: systemName)
                    Spacer()
                } else {
                    Image(systemName: systemName)
                }
            }
            .padding()
            .padding([.leading, .trailing], 48)
            .bold()
            .font(.title)
            .foregroundStyle(iconColor)
            .background(backgroundColor)
            .clipShape(.buttonBorder)
            .contentShape(Rectangle())
        }
    }
}

#Preview {
    VStack {
        PrimaryButton("Custom title", action: { }) // swiftlint:disable:this trailing_closure
        IconButton(systemName: "house", action: { }) // swiftlint:disable:this trailing_closure
    }
}
