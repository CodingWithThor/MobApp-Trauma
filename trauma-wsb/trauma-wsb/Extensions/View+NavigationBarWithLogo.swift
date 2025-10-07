//
//  View+NavigationBarWithLogo.swift
//  trauma
//
//  Created by Marcin Klisz on 26/03/2025.
//

import Foundation
import SwiftUI

struct NavigationBarWithLogo: ViewModifier {
    func body(content: Content) -> some View {
        content
            .toolbar {
                ToolbarItem(placement: .principal) {
                    AppLogoView()
                }
            }
    }
}

extension View {
    public func navigationBarWithLogo() -> some View {
        modifier(NavigationBarWithLogo())
    }
}
