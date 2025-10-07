//
//  View+AdjustSizeToDynamicType.swift
//  trauma-wsb
//
//  Created by Marcin Klisz on 25/01/2025.
//

import SwiftUI

struct DynamicTypeSizeVIewMatcher: ViewModifier {
    @Environment(\.dynamicTypeSize) var dynamicTypeSize
    let minWidth: CGFloat
    let minHeight: CGFloat
    let idealWidth: CGFloat
    let idealHeight: CGFloat

    func body(content: Content) -> some View {
        switch dynamicTypeSize {
        case .xSmall, .small:
            content
                .frame(width: minWidth, height: minHeight)
        case .medium, .large:
            content
                .frame(width: idealWidth, height: idealHeight)
        case .xLarge:
            content
                .frame(width: idealWidth + 2, height: idealHeight + 2)
        case .xxLarge:
            content
                .frame(width: idealWidth + 4, height: idealHeight + 4)
        case .xxxLarge:
            content
                .frame(width: idealWidth + 6, height: idealHeight + 6)
        case .accessibility1, .accessibility2:
            content
                .frame(width: idealWidth * 1.5, height: idealHeight * 1.5)
        case .accessibility3, .accessibility4, .accessibility5:
            content
                .frame(width: idealWidth * 1.75, height: idealHeight * 1.75)
        @unknown default:
            content
                .frame(width: idealWidth, height: idealHeight)
        }
    }
}

extension View {
    public func adjustSizeToDynamicType(
        minWidth: CGFloat? = nil, minHeight: CGFloat? = nil,
        idealWidth: CGFloat, idealHeight: CGFloat
    ) -> some View {
        modifier(
            DynamicTypeSizeVIewMatcher(
                minWidth: minWidth ?? idealWidth,
                minHeight: minHeight ?? idealHeight, idealWidth: idealWidth,
                idealHeight: idealHeight)
        )
    }
}
