//
//  File.swift
//  trauma
//
//  Created by Marcin Klisz on 22/02/2025.
//

import SwiftUI

struct SurveyQuestionView: View {
    enum Variant: Hashable {
        case singleQuestion(QuestionConfiguration)
        case multipleQuestions([QuestionConfiguration])
    }

    struct QuestionConfiguration: Equatable, Hashable, Identifiable {
        let id: UUID
        let question: String
        let answers: [String]
        let questionId: Int
        let sectionId: Int
        let totalQuestionCount: Int
        let category: QuestionCategory
    }

    let configuration: Variant
    let dismissAction: DismissAction

    @Environment(SurveyViewModel.self) private var viewModel
    @State private var startDate: Date = .now
    @State private var selections: [QuestionConfiguration: Int?] = [:]
    @State private var currentQuestionIndex: Int = 0
    @ScaledMetric private var textSize = 18

    var body: some View {
        switch configuration {
            case .singleQuestion(let config):
                singleQuestionView(config)
                    .onAppear {
                        startDate = .now
                    }
                    .customNavigation(dismissAction: dismissAction)
                    .appliedBackgroundColor()
            case .multipleQuestions(let configs):
                multipleQuestionConfiguration(configs)
                    .onAppear {
                        startDate = .now
                    }
                    .customNavigation(dismissAction: dismissAction)
                    .appliedBackgroundColor()
            }
    }

    // MARK: Main screen variants

    private func singleQuestionView(_ configuration: QuestionConfiguration) -> some View {
        VStack(alignment: .center, spacing: 24) {
            SurveyProgressView(currentQuestionIndex: $currentQuestionIndex, configuration: .init(questionsCount: 1,
                                                                                                totalQuestionCount: configuration.totalQuestionCount,
                                                                                                sectionIndex: configuration.sectionId,
                                                                                                answersVariant: configuration.answers,
                                                                                                finalQuestionIndex: nil,
                                                                                                answersCount: configuration.answers.count))
            Spacer()
            questionSection(configuration)
            Spacer()
            buttonSection([configuration])
        }
        .padding(12)
    }

    private func multipleQuestionConfiguration(_ configs: [QuestionConfiguration]) -> some View {
        ScrollView {
            VStack {
                if let firstConfiguration = configs.first, let lastConfiguration = configs.last {
                    SurveyProgressView(currentQuestionIndex: $currentQuestionIndex,
                                       configuration: .init(questionsCount: configs.count,
                                                            totalQuestionCount: firstConfiguration.totalQuestionCount,
                                                            sectionIndex: firstConfiguration.sectionId,
                                                            answersVariant: firstConfiguration.answers,
                                                            finalQuestionIndex: lastConfiguration.questionId,
                                                            answersCount: firstConfiguration.answers.count))
                    .onAppear {
                        currentQuestionIndex = firstConfiguration.questionId
                    }
                }
                ForEach(configs, id: \.id) { config in
                    questionSection(config)
                        .padding(.bottom, 18)
                }
                buttonSection(configs)
                    .padding(.top, 12)
            }
            .padding(12)
        }
        .scrollBounceBehavior(.basedOnSize)
    }

    private func buttonSection(_ configurations: [QuestionConfiguration]) -> some View {
        HStack {
            Spacer()
            IconButton(systemName: "arrow.right") {
                submit(configurations)
            }
            .disabled(canProceed(configurations))
            Spacer()
        }
    }

    private func canProceed(_ configurations: [QuestionConfiguration]) -> Bool {
        selections.count != configurations.count
    }

    private func questionSection(_ config: QuestionConfiguration) -> some View {
        VStack(alignment: .center, spacing: 24) {
            Text(config.question.localized())
                .font(.system(size: textSize))
                .padding(6)
                .multilineTextAlignment(.leading)
                .minimumScaleFactor(0.5)
            AnswerPicker(selection: getBinding(for: config), answers: config.answers, cornerRadius: 15)
                .padding([.leading, .trailing], 12)
        }
    }

    private func getBinding(for question: QuestionConfiguration) -> Binding<Int?> {
        Binding(get: { selections[question] ?? nil },
                set: {
            selections[question] = $0
            currentQuestionIndex = currentQuestionIndex < question.questionId ? question.questionId : currentQuestionIndex
        })
    }


    private func submit(_ configurations: [QuestionConfiguration]) {
        let questions = configurations.map { config in
            Question(
                questionId: config.questionId,
                answer: selections[config]!!,
                responseTime: Date.now.timeIntervalSince(startDate),
                sectionIndex: config.sectionId,
                id: config.id,
                category: config.category)

        }
        viewModel.navigateTo(.nextQuestion(questions))
    }
}

#Preview("Multiple questions") {
    @Previewable @State var viewModel = SurveyViewModel(persitenceCoordinator: MockPersistenceCoordinator())
    NavigationView {
        SurveyQuestionView(configuration: .multipleQuestions([.fixture(), .fixture(), .fixture()]),
                           dismissAction: EnvironmentValues().dismiss)
            .environment(viewModel)
    }
}

#Preview("Single questions") {
    @Previewable @State var viewModel = SurveyViewModel(persitenceCoordinator: MockPersistenceCoordinator())
    NavigationView {
        SurveyQuestionView(configuration: .singleQuestion(.fixture()),
                           dismissAction: EnvironmentValues().dismiss)
            .environment(viewModel)
    }
}

extension SurveyQuestionView.QuestionConfiguration {
    static func fixture() -> SurveyQuestionView.QuestionConfiguration {
        SurveyQuestionView.QuestionConfiguration(id: UUID(),
                              question: "Very Long Question Very Long Question Very Long Question Very Long QuestionVery Long Question",
                              answers: ["Fixture Answer 1",
                                        "Fixture Answer 2",
                                        "Fixture Answer 3",
                                        "Fixture Answer 4",
                                        "Fixture Answer 5",
                                        "Fixture Answer 6",
                                        "Fixture Answer 7"],
                                                 questionId: 3,
                                                 sectionId: 2,
                                                 totalQuestionCount: 4,
                                                 category: .avoidance)
    }
}
