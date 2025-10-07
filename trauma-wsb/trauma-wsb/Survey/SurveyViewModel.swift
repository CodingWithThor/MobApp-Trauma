//
//  SurveyViewModel.swift
//  trauma
//
//  Created by Marcin Klisz on 22/02/2025.
//

import Foundation
import SwiftUI
import SwiftData

enum SurveyNavigationDestination: Hashable {
    case nextSectionDescription
    case nextQuestion([Question])
    case nextSectionQuestion
    case personalQuestionare
    case thankYouScreen
    case surveyPresentationStyleSelection
}

enum SurveyPresentationStyle: String, Hashable, CaseIterable {
    case singlePerPage = "survey_style_selection_single"
    case triplePerPage = "survey_style_selection_three"
    case allFromSection = "survey_style_selection_all"
}

@MainActor
@Observable class SurveyViewModel {
    var navigationPath: NavigationPath

    private let metaDataProvider: SurveyMetadataProvider
    private var questionare: [Question] = []
    private var questionConfiguration: [SurveyQuestionView.QuestionConfiguration]
    private var sections = [0, 1, 2]
    private var surveyService: SurveyService
    private var survey: Survey
    private var persistenceCoordinator: PersistenceCoordinator
    private var surveyPresentationStyle: SurveyPresentationStyle

    init(
        formMetadataProvider: SurveyMetadataProvider = DefaultSurveyMetadataProvider(),
        surveyService: SurveyService = DefaultSurveyService(),
        persitenceCoordinator: PersistenceCoordinator,
        survey: Survey? = nil
    ) {
        self.metaDataProvider = formMetadataProvider
        self.questionConfiguration = []
        self.navigationPath = NavigationPath()
        self.surveyService = surveyService
        self.survey = survey ?? Survey()
        self.persistenceCoordinator = persitenceCoordinator
        self.surveyPresentationStyle = .singlePerPage
        self.sections.forEach { index in
            let questions = metaDataProvider.getQuestions(for: index)
            let answers = metaDataProvider.getAnswerVariants(for: index)

            guard !questions.isEmpty else { return }

            for (questionIndex, question) in questions.enumerated() {
                let config = SurveyQuestionView.QuestionConfiguration(
                    id: UUID(),
                    question: question.0,
                    answers: answers,
                    questionId: questionIndex,
                    sectionId: index,
                    totalQuestionCount: questions.count,
                    category: question.1)
                questionConfiguration.append(config)
            }
        }
        continiueIfNeeded()
    }

    func savePersonalInfo(gender: Int, profession: String, voivodeship: String) {
        survey.personalInfo = PersonalInfo(gender: gender,
                                           profession: profession,
                                           voivodeship: voivodeship)
    }

    func continiueIfNeeded() {
        guard !survey.sections.isEmpty else { return }
        let questions = survey.sections.flatMap { $0.questions }
        questionare += questions
        navigateTo(.surveyPresentationStyleSelection)
    }

    func cleanUpIfNeeded() {
        if !survey.sections.allSatisfy(\.isCompleted) {
            persistenceCoordinator.removeSurvey(survey)
        }
    }

    private func findKeyForValue(value: String, dictionary: [String: String]) -> String {
        var result: String?
        dictionary.forEach { (dictKey: String, dictValue: String) in
            if dictValue.contains(value.localized()) {
                result = dictKey
            }
        }
        return result ?? value
    }

    func navigateTo(_ destination: SurveyNavigationDestination) {
        switch destination {
        case .nextQuestion(let questions):
            navigateToNextQuestion(questions)
        case .nextSectionQuestion, .nextSectionDescription:
            navigateToNextSection(destination)
        case .personalQuestionare:
            navigationPath.append(makePersonalQuestionareConfiguration())
        case .thankYouScreen:
            let config = makeThankYouScreenConfiguration()
            sendSurvey()
            navigationPath.append(SurveySummaryView.Variant.description(config))
        case .surveyPresentationStyleSelection:
            navigationPath.append(surveyPresentationStyle)
        }
    }

    func beginSurvey(with style: SurveyPresentationStyle) {
        surveyPresentationStyle = style
        if questionare.isEmpty {
            navigateTo(.personalQuestionare)
        } else {
            navigateTo(.nextSectionDescription)
        }
    }

    private func navigateToNextSection(_ destination: SurveyNavigationDestination) {
        let questionConfing: SurveyQuestionView.QuestionConfiguration
        if questionare.isEmpty {
            guard let firstQuestionConfig = questionConfiguration.first else { return }
            questionConfing = firstQuestionConfig
        } else {
            guard let currentQuestion = questionare.last,
                  let nextSectionQuestion = questionConfiguration.first(where: { $0.sectionId > currentQuestion.sectionIndex }) else { return }
            questionConfing = nextSectionQuestion
        }

        if destination == .nextSectionQuestion {
            let questionsInSections = questionConfiguration.filter { $0.sectionId == questionConfing.sectionId }
            switch surveyPresentationStyle {
            case .singlePerPage:
                navigationPath.append(SurveyQuestionView.Variant.singleQuestion(questionConfing))
            case .triplePerPage:
                let nextThreeQuestions = questionsInSections.filter { (0...2).contains($0.questionId) }
                navigationPath.append(SurveyQuestionView.Variant.multipleQuestions(nextThreeQuestions))
            case .allFromSection:
                navigationPath.append(SurveyQuestionView.Variant.multipleQuestions(questionsInSections))
            }

        } else if destination == .nextSectionDescription {
            let configuration = makeDescription(for: questionConfing.sectionId)
            navigationPath.append(SurveySummaryView.Variant.description(configuration))
        }
    }

    private func naviagteToSectionDescription(sectionIndex: Int) {
        let descriptionConfig = makeDescription(for: sectionIndex)
        navigationPath.append(SurveySummaryView.Variant.description(descriptionConfig))
    }

    private func navigateToNextQuestion(_ currentQuestions: [Question]) {
        insertQuestion(currentQuestions)
        guard
            let currentQuestion = questionare.last,
            let currentQuestionIndex = questionConfiguration.firstIndex(where: { $0.id == currentQuestion.id }),
            let currentQuestionConfiguration = questionConfiguration.first(where: { $0.id == currentQuestion.id }) else { fatalError() }

        if currentQuestionConfiguration.questionId == currentQuestionConfiguration.totalQuestionCount - 1 {
            let summaryConfig = makeSummary(for: currentQuestion.sectionIndex)
            navigationPath.append(SurveySummaryView.Variant.summary(summaryConfig))
        } else {
            let nextQuestionConfig = questionConfiguration[currentQuestionIndex + 1]
            let questionsInSections = questionConfiguration.filter { $0.sectionId == nextQuestionConfig.sectionId }
            switch surveyPresentationStyle {
            case .singlePerPage:
                navigationPath.append(SurveyQuestionView.Variant.singleQuestion(nextQuestionConfig))
            case .triplePerPage:
                    let nextThreeQuestions = questionsInSections.filter {
                        (nextQuestionConfig.questionId...nextQuestionConfig.questionId+2).contains($0.questionId)
                    }
                navigationPath.append(SurveyQuestionView.Variant.multipleQuestions(nextThreeQuestions))
            case .allFromSection:
                navigationPath.append(SurveyQuestionView.Variant.multipleQuestions(questionsInSections))
            }
        }
    }

    private func insertQuestion(_ questions: [Question]) {
        questionare += questions
        guard let question = questions.last else { fatalError("problem occured with getting last question") }
        if let sectionIndex = survey.sections.firstIndex(where: { $0.sectionIndex == question.sectionIndex }) {
            questions.forEach { persistenceCoordinator.insertQuestion($0, for: survey.sections[sectionIndex]) }
        } else {
            let newSection = SurveySection(sectionIndex: question.sectionIndex, questions: questions)
            persistenceCoordinator.inserSection(section: newSection, for: survey)
        }
    }

    private func makeDescription(for section: Int) -> SurveySummaryView.DescriptionConfiguration {
        let questionCountFormat: String?
        if let questionCount = questionConfiguration.first(where: { $0.sectionId == section })?.totalQuestionCount {
            questionCountFormat  = String(format: "survey_screen_questions_description_format".localized(), questionCount.description)
        } else { questionCountFormat = nil }
        switch section {
        case 0:
                return SurveySummaryView.DescriptionConfiguration(mainTitle: "survey_screen_first_section_title".localized(),
                                                                  mainText: "survey_screen_first_section_description".localized(),
                                                              questionCountDescription: questionCountFormat,
                                                                  answersDescription: "survey_screen_first_section_answers_description".localized())
        case 1:
            return SurveySummaryView.DescriptionConfiguration(
                mainTitle: "survey_screen_second_section_title",
                mainText: "survey_screen_second_section_description",
                questionCountDescription: questionCountFormat,
                answersDescription: "survey_screen_second_section_answers_description")
        case 2:
            return SurveySummaryView.DescriptionConfiguration(
                mainTitle: "survey_screen_third_section_title",
                mainText: "survey_screen_third_section_description",
                questionCountDescription: questionCountFormat,
                answersDescription: "survey_screen_third_section_answers_description")
        default:
            fatalError("should not happen")
        }
    }

    private func makeSummary(for section: Int) -> SurveySummaryView.SummaryConfiguration {
        switch section {
        case 0:
            return SurveySummaryView.SummaryConfiguration(sectionId: 1,
                                                          totalSectionCount: 3,
                                                          sectionResult: survey.sections[section].result,
                                                          isLastSection: false)
        case 1:
            return SurveySummaryView.SummaryConfiguration(sectionId: 2,
                                                          totalSectionCount: 3,
                                                          sectionResult: survey.sections[section].result,
                                                          isLastSection: false)
        case 2:
            return SurveySummaryView.SummaryConfiguration(sectionId: 3,
                                                          totalSectionCount: 3,
                                                          sectionResult: survey.sections[section].result,
                                                          isLastSection: true)
        default:
            fatalError("Should not happen")
        }
    }

    private func makePersonalQuestionareConfiguration() -> SurveyPersonalQuestionareView.Configuration {
        SurveyPersonalQuestionareView.Configuration(
            genderOptions: [], // MK: Business decision to temporally hide gender question
            professionOptions:
                metaDataProvider.getAnswerVariantsForPrsonalSection(for: 1),
            stateOptions: metaDataProvider.getAnswerVariantsForPrsonalSection(
                for: 2))
    }

    private func makeThankYouScreenConfiguration() -> SurveySummaryView.DescriptionConfiguration {
        SurveySummaryView.DescriptionConfiguration(mainTitle: "survey_thank_you_screen_title".localized(),
                                                   mainText: "survey_thank_you_screen_main_text".localized(),
                                                   footer: "survey_thank_you_screen_footer".localized())
    }

    private func sendSurvey() {
        surveyService.sendSurvey(survey: survey) { result in
            switch result {
            case .success(let success):
                print("✅ Response Successfuly delivered \(success.description)")
            case .failure(let failure):
                print("❌ Failed to deliver: error\(failure.localizedDescription)")
            }
        }
    }
}
