//
//  View+BackgroundColor.swift
//  trauma
//
//  Created by Marcin Klisz on 23/05/2025.
//

import Foundation
import SwiftUI

struct ViewWithAppliedBackgroundColor: ViewModifier {
    func body(content: Content) -> some View {
        ZStack {
            Rectangle()
                .foregroundStyle(Color.background)
                .ignoresSafeArea(.all)
            content
        }
    }
}

extension View {
    public func appliedBackgroundColor() -> some View {
        modifier(ViewWithAppliedBackgroundColor())
    }
}
