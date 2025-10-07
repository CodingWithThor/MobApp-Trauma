//
//  Shield.swift
//  trauma
//
//  Created by Marcin Klisz on 27/05/2025.
//

import SwiftUI

struct Shield: View {
    var body: some View {
        HStack(spacing: 15) {
            Text("frequency_badge_label")
                .font(.headline)
            Image(systemName: "shield")
                .resizable()
                .frame(width: 24, height: 32)
        }
            .foregroundStyle(Color.shield)
            .padding()
            .background {
                RoundedRectangle(cornerRadius: 15)
                    .stroke(Color.shield, lineWidth: 2)
            }
    }
}

#Preview {
    Shield()
}
