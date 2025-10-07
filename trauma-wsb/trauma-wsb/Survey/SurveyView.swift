//
//  SurveyScreen.swift
//  trauma
//
//  Created by Marcin Klisz on 22/02/2025.
//

import SwiftUI
import SwiftData

struct SurveyView: View {
    @State var viewModel: SurveyViewModel
    @Environment(\.dismiss) private var dismissSurvey

    var body: some View {
        NavigationStack(path: $viewModel.navigationPath) {
            ScrollView {
                VStack(alignment: .center, spacing: 12) {
                    formDescription
                    Spacer()
                    IconButton(systemName: "arrow.right") {
                        viewModel.navigateTo(.surveyPresentationStyleSelection)
                    }
                }
                .padding([.leading, .trailing, .bottom], 12)
            }
            .customNavigation(dismissAction: dismissSurvey, withAlert: false)
            .navigationDestination(for: SurveyQuestionView.Variant.self) { config in
                SurveyQuestionView(configuration: config, dismissAction: dismissSurvey)
            }
            .navigationDestination(for: SurveySummaryView.Variant.self) { config in
                SurveySummaryView(configuration: config, dismissAction: dismissSurvey)
            }
            .navigationDestination(for: SurveyPersonalQuestionareView.Configuration.self) { config in
                SurveyPersonalQuestionareView(configuration: config, dismissAction: dismissSurvey)
            }
            .navigationDestination(for: SurveyPresentationStyle.self) { _ in
                SurveyStyleSelectionView(dismissAction: dismissSurvey)
            }
            .appliedBackgroundColor()
        }
        .environment(viewModel)
    }

    private var formDescription: some View {
        let surveyDescription = [
            "survey_screen_first_section_description",
            "survey_screen_second_section_description",
            "survey_screen_third_section_description"
        ]
        return VStack(alignment: .center, spacing: 24) {
            Text("survey_screen_description_header")
                .bold()
                .padding(.bottom, 12)
            ForEach(Array(surveyDescription.enumerated()), id: \.offset) { index, item in
                HStack(alignment: .firstTextBaseline) {
                    Text("\(index + 1).")
                        .bold()
                    JustifiedText(item.localized())
                }
            }
        }
    }
}

#Preview {
    SurveyView(viewModel: .init(persitenceCoordinator: DefaultPersistenceCoordinator(context: MockDataContainer.mockModelContext())))
}
