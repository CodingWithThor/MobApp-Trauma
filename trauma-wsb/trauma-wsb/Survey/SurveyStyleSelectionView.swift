//
//  SurveyStyleSelectionView.swift
//  trauma
//
//  Created by Marcin Klisz on 01/06/2025.
//

import SwiftUI

struct SurveyStyleSelectionView: View {
    let dismissAction: DismissAction
    @State private var selection: SurveyPresentationStyle = .singlePerPage
    @Environment(SurveyViewModel.self) private var viewModel

    var body: some View {
        VStack {
            Spacer()
            Text("survey_style_selection_label")
            Picker("", selection: $selection) {
                ForEach(SurveyPresentationStyle.allCases, id: \.hashValue) { style in
                    Text(style.rawValue.localized()).tag(style)
                }
            }.pickerStyle(.menu)
            Spacer()
            IconButton(systemName: "arrow.right") {
                viewModel.beginSurvey(with: selection)
            }
        }
        .padding(12)
        .appliedBackgroundColor()
        .customNavigation(dismissAction: dismissAction)
    }
}

#Preview {
    SurveyStyleSelectionView(dismissAction: EnvironmentValues().dismiss)
}
