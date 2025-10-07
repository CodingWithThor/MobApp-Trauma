//
//  SectionSummaryView.swift
//  trauma
//
//  Created by Marcin Klisz on 23/02/2025.
//

import SwiftUI

struct SurveySummaryView: View {
    enum Variant: Hashable {
        case summary(SummaryConfiguration)
        case description(DescriptionConfiguration)
    }

    struct DescriptionConfiguration: Equatable, Hashable {
        let mainTitle: String
        let mainText: String
        let questionCountDescription: String?
        let answersDescription: String?
        let footer: String

        init(mainTitle: String,
             mainText: String,
             questionCountDescription: String? = nil,
             answersDescription: String? = nil,
             footer: String = "survey_section_description_footer".localized()) {
            self.mainTitle = mainTitle
            self.mainText = mainText
            self.questionCountDescription = questionCountDescription
            self.answersDescription = answersDescription
            self.footer = footer
        }
    }

    struct SummaryConfiguration: Equatable, Hashable {
        let sectionId: Int
        let totalSectionCount: Int
        let sectionResult: SectionResult
        let isLastSection: Bool
    }

    let configuration: Variant
    let dismissAction: DismissAction
    @Environment(SurveyViewModel.self) private var viewModel
    @State private var isExpanded: Bool = false

    var body: some View {
        ScrollView {
            VStack {
                switch configuration {
                case .summary(let summaryConfiguration):
                    makeSummaryView(summaryConfiguration)
                case .description(let descriptionConfiguration):
                    makeDescriptionView(descriptionConfiguration)
                }
            }
            .padding([.leading, .trailing, .bottom], 24)
        }
        .scrollBounceBehavior(.basedOnSize)
        .multilineTextAlignment(.center)
        .customNavigation(dismissAction: dismissAction)
        .appliedBackgroundColor()
    }

    @ViewBuilder
    private func makeExpandableSummaryView(_ configuration: SummaryConfiguration) -> some View {
        Text("summary_screen_section_score")
        VStack {
            Text(configuration.sectionResult.traumaPossibility.rawValue.localized())
            ResultMeter(possibility: configuration.sectionResult.traumaPossibility)
        }
            .padding([.top, .bottom], 16)
        switch configuration.sectionResult.traumaPossibility {
        case .low:
            Text("summary_screen_section_low_score_description")
        case .medium:
            Text("summary_screen_section_medium_score_description")
        case .high:
            Text("summary_screen_section_high_score_description")
        }
        Button {
            isExpanded.toggle()
        } label: {
            HStack(spacing: 6) {
                Text("sumary_screen_score_description_expand_button")
                Image(systemName: "arrow.down")
                    .rotationEffect(isExpanded ? Angle(degrees: -180) : .zero)
                    .animation(.easeInOut(duration: 0.3), value: isExpanded)
            }
            .padding(10)
            .background {
                RoundedRectangle(cornerRadius: 15)
                    .stroke(lineWidth: 2)
            }
        }

        .padding(.top, 12)
        QuestionsCategoryScoreView(categoriesScore: configuration.sectionResult.categoriesScore)
            .padding(.bottom, 16)
            .opacity(isExpanded ? 1 : 0)
        Spacer()
        makeButtonsSectionForSummaryView(configuration)
    }

    @ViewBuilder
    private func makeStaticSummaryView(_ configuration: SummaryConfiguration) -> some View {
        Text("summary_screen_section_score")
            .padding(.bottom, 32)
        if configuration.sectionId == 2 {
            Text("second_section_description")
                .bold()
        } else if configuration.sectionId == 3 {
            Text("third_section_description")
                .bold()
        }
        QuestionsCategoryScoreView(categoriesScore: configuration.sectionResult.categoriesScore)
            .padding([.bottom, .top], 16)
        Spacer()
        makeButtonsSectionForSummaryView(configuration)
    }

    @ViewBuilder
    private func makeButtonsSectionForSummaryView(_ configuration: SummaryConfiguration) -> some View {
        VStack(spacing: 12) {
            if !configuration.isLastSection {
                Text(
                    String(format: "summary_screen_continiue_to_next_section".localized(),
                           configuration.sectionId.description,
                           configuration.totalSectionCount.description))
                .lineLimit(2, reservesSpace: true)
                .padding(.bottom, 16)
                IconButton(systemName: "arrow.right") {
                    configuration.isLastSection ? viewModel.navigateTo(.thankYouScreen) : viewModel.navigateTo(.nextSectionDescription)
                }
                IconButton(systemName: "house", iconColor: .border, backgroundColor: .homeButton) {
                    dismissAction()
                }
            } else {
                Text("Badanie 3 na 3 zostało ukończone")
                .lineLimit(2, reservesSpace: true)
                .padding(.bottom, 16)
                IconButton(systemName: "arrow.right") {
                    configuration.isLastSection ? viewModel.navigateTo(.thankYouScreen) : viewModel.navigateTo(.nextSectionDescription)
                }
            }
        }
    }

    @ViewBuilder
    private func makeSummaryView(_ configuration: SummaryConfiguration) -> some View {
        switch configuration.sectionId {
        case 1:
            makeExpandableSummaryView(configuration)
        default:
            makeStaticSummaryView(configuration)
        }
    }

    @ViewBuilder
    private func makeDescriptionView(_ configuration: DescriptionConfiguration) -> some View {
        VStack(alignment: .center, spacing: 44) {
            Text(configuration.mainTitle.localized())
                .bold()
                .font(.headline)
            Text(configuration.mainText.localized())
            if let questionCountDescription = configuration.questionCountDescription {
                Text(questionCountDescription.localized())
            }
            if let answersDescription = configuration.answersDescription {
                Text(answersDescription.localized())
            }
            Text(configuration.footer)
                .padding(.top, configuration.answersDescription == nil ? 30 : 0)
            if configuration.answersDescription != nil && configuration.answersDescription != nil {
                PrimaryButton("survey_section_description_begin_next_button") {
                    viewModel.navigateTo(.nextSectionQuestion)
                }
            } else {
                IconButton(systemName: "house", iconColor: .border, backgroundColor: .homeButton) {
                    dismissAction()
                }
            }
        }
    }
}

#Preview("Description Variant") {
    @Previewable @State var viewModel = SurveyViewModel(persitenceCoordinator: MockPersistenceCoordinator())
    NavigationView {
        SurveySummaryView(
            configuration: .description(
                .init(mainTitle: "Fixture main title",
                      mainText: "fixture section description",
                      questionCountDescription: "fixture question count description",
                      answersDescription: "fixture answer description")), dismissAction: EnvironmentValues().dismiss
        )
        .environment(viewModel)
    }
}

#Preview("Summary Variant") {
    @Previewable @State var viewModel = SurveyViewModel(persitenceCoordinator: MockPersistenceCoordinator())
    NavigationView {
        SurveySummaryView(configuration: .summary(.init(sectionId: 1,
                                                        totalSectionCount: 3,
                                                        sectionResult: .fixture(),
                                                        isLastSection: false)),
                          dismissAction: EnvironmentValues().dismiss)
        .environment(viewModel)
    }
}

#Preview("Thank you variant") {
    @Previewable @State var viewModel = SurveyViewModel(persitenceCoordinator: MockPersistenceCoordinator())
    let config = SurveySummaryView.DescriptionConfiguration(mainTitle: "survey_thank_you_screen_title".localized(),
                                                            mainText: "survey_thank_you_screen_main_text".localized(),
                                                            footer: "survey_thank_you_screen_footer".localized())
    NavigationView {
        SurveySummaryView(configuration: .description(config), dismissAction: EnvironmentValues().dismiss)
            .environment(viewModel)
    }
}
