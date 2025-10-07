//
//  SurveyResultsView.swift
//  trauma
//
//  Created by Mateusz Piernicki on 22/05/2025.
//

import Foundation
import SwiftUI

struct SurveyResultsView: View {
    let survey: Survey
    var body: some View {
        ScrollView {
            Text(String(format: "summary_screen_survey_title".localized(), survey.startDate.formatted(date: .numeric, time: .omitted).description))
                .bold()
                .font(.system(size: 21))
                .padding()
            ForEach(Array(zip(survey.sections.indices, survey.sections)), id: \.0) { index, section in
                VStack(alignment: .center, spacing: 12) {
                    resultMeter(for: section.result, index: index)
                    QuestionsCategoryScoreView(categoriesScore: section.result.categoriesScore)
                }
                .padding(.bottom, 21)
            }
            .padding(24)
        }
        .navigationBarWithLogo()
        .appliedBackgroundColor()
    }

    @ViewBuilder
    func resultMeter(for result: SectionResult, index: Int) -> some View {
        VStack(spacing: 12) {
            Text(makeSectionHeader(index: index).localized())
                .bold()
                .multilineTextAlignment(.center)
            if index == 0 {
                Text("summary_screen_section_score")
                Text(result.traumaPossibility.rawValue.localized())
            }
        }
    }

    private func makeSectionHeader(index: Int) -> String {
        switch index {
        case 0:
            "first_section_description"
        case 1:
            "second_section_description"
        case 2:
            "third_section_description"
        default:
            ""
        }
    }
}

#Preview {
    NavigationView {
        SurveyResultsView(survey: .fixture())
    }
}
