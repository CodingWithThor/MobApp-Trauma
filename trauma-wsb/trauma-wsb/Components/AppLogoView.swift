//
//  AppLogoView.swift
//  trauma
//
//  Created by Marcin Klisz on 26/03/2025.
//

import SwiftUI

struct AppLogoView: View {
    var body: some View {
        HStack(spacing: 6) {
            Image(.appLogo)
                .resizable()
                .scaledToFit()
            Text("app_name")
                .bold()
        }
    }
}

#Preview {
    AppLogoView()
}
