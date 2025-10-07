//
//  SurveyMetadataProvider.swift
//  trauma
//
//  Created by Marcin Klisz on 22/02/2025.
//

import Foundation

protocol SurveyMetadataProvider {
    func getAnswerVariantsForPrsonalSection(for questionIndex: Int) -> [String]
    func getAnswerVariants(for sectionIndex: Int) -> [String]
    func getQuestions(for sectionIndex: Int) -> [(String, QuestionCategory)]
}

struct DefaultSurveyMetadataProvider: SurveyMetadataProvider {
    func getAnswerVariants(for sectionIndex: Int) -> [String] {
        switch sectionIndex {
        case 0:
            [
                "questionare_first_section_answer_1",
                "questionare_first_section_answer_2",
                "questionare_first_section_answer_3",
                "questionare_first_section_answer_4",
                "questionare_first_section_answer_5"
            ]
        case 1:
            [
                "questionare_second_section_answer_1",
                "questionare_second_section_answer_2",
                "questionare_second_section_answer_3",
                "questionare_second_section_answer_4",
                "questionare_second_section_answer_5"
            ]
        case 2:
            [
                "questionare_third_section_answer_1",
                "questionare_third_section_answer_2",
                "questionare_third_section_answer_3",
                "questionare_third_section_answer_4",
                "questionare_third_section_answer_5",
                "questionare_third_section_answer_6",
                "questionare_third_section_answer_7"
            ]
        default:
            []
        }
    }

    func getAnswerVariantsForPrsonalSection(for questionIndex: Int) -> [String] {
        switch questionIndex {
        case 0:
            [
                "questionare_personal_section_gender_male",
                "questionare_personal_section_gender_female",
                "questionare_personal_section_gender_other"
            ]
        case 1:
            [
                "medical-rescuers",
                "nursing-staff",
                "doctors",
                "psychologists",
                "police-officers",
                "firefighters",
                "social-workers",
                "probation-officers",
                "clergy",
                "media-workers",
                "refugee-assistance"
            ]
        case 2:
            [
                "dolnoslaskie",
                "kujawsko-pomorskie",
                "lubelskie",
                "lubuskie",
                "lodzkie",
                "malopolskie",
                "mazowieckie",
                "opolskie",
                "podkarpackie",
                "podlaskie",
                "pomorskie",
                "slaskie",
                "swietokrzyskie",
                "warminsko-mazurskie",
                "wielkopolskie",
                "zachodniopomorskie"
            ]
        default:
            []
        }
    }
    // swiftlint:disable:next function_body_length
    func getQuestions(for sectionIndex: Int) -> [(String, QuestionCategory)] {
        switch sectionIndex {
        case 0:
            [
                ("questionare_first_section_question_1", .intrusion),
                ("questionare_first_section_question_2", .intrusion),
                ("questionare_first_section_question_3", .intrusion),
                ("questionare_first_section_question_4", .intrusion),
                ("questionare_first_section_question_5", .intrusion),
                ("questionare_first_section_question_6", .avoidance),
                ("questionare_first_section_question_7", .avoidance),
                ("questionare_first_section_question_8", .negativeChanges),
                ("questionare_first_section_question_9", .negativeChanges),
                ("questionare_first_section_question_10", .negativeChanges),
                ("questionare_first_section_question_11", .negativeChanges),
                ("questionare_first_section_question_12", .negativeChanges),
                ("questionare_first_section_question_13", .negativeChanges),
                ("questionare_first_section_question_14", .negativeChanges),
                ("questionare_first_section_question_15", .increasedArousal),
                ("questionare_first_section_question_16", .increasedArousal),
                ("questionare_first_section_question_17", .increasedArousal),
                ("questionare_first_section_question_18", .increasedArousal),
                ("questionare_first_section_question_19", .increasedArousal),
                ("questionare_first_section_question_20", .increasedArousal)
            ]
        case 1:
            [
                ("questionare_second_section_question_1", .empatheticConcern),
                ("questionare_second_section_question_2", .perspectiveIssues),
                ("questionare_second_section_question_3", .personalSuffering),
                ("questionare_second_section_question_4", .perspectiveIssues),
                ("questionare_second_section_question_5", .personalSuffering),
                ("questionare_second_section_question_6", .empatheticConcern),
                ("questionare_second_section_question_7", .personalSuffering),
                ("questionare_second_section_question_8", .perspectiveIssues),
                ("questionare_second_section_question_9", .empatheticConcern),
                ("questionare_second_section_question_10", .personalSuffering),
                ("questionare_second_section_question_11", .perspectiveIssues),
                ("questionare_second_section_question_12", .empatheticConcern),
                ("questionare_second_section_question_13", .personalSuffering),
                ("questionare_second_section_question_14", .perspectiveIssues),
                ("questionare_second_section_question_15", .empatheticConcern)
            ]
        case 2:
            [
                ("questionare_third_section_question_1", .cognitiveRestructuring),
                ("questionare_third_section_question_2", .resolutionAcceptance),
                ("questionare_third_section_question_3", .denial),
                ("questionare_third_section_question_4", .resolutionAcceptance),
                ("questionare_third_section_question_5", .resolutionAcceptance),
                ("questionare_third_section_question_6", .resolutionAcceptance),
                ("questionare_third_section_question_7", .guiltBlame),
                ("questionare_third_section_question_8", .guiltBlame),
                ("questionare_third_section_question_9", .denial),
                ("questionare_third_section_question_10", .guiltBlame),
                ("questionare_third_section_question_11", .selfComparisonProblems),
                ("questionare_third_section_question_12", .denial),
                ("questionare_third_section_question_13", .selfComparisonProblems),
                ("questionare_third_section_question_14", .selfComparisonProblems),
                ("questionare_third_section_question_15", .cognitiveRestructuring),
                ("questionare_third_section_question_16", .cognitiveRestructuring),
                ("questionare_third_section_question_17", .denial)
            ]
        default:
            []
        }
    }
}
