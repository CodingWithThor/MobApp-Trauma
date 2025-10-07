//
//  QuestionCategory.swift
//  trauma
//
//  Created by Marcin Klisz on 26/03/2025.
//

import Foundation
import SwiftData

@Model
class SurveySection {
    var sectionIndex: Int
    @Relationship(deleteRule: .cascade)
    var questions: [Question] = []
    var result: SectionResult {
        calculateResult()
    }

    init(sectionIndex: Int, questions: [Question]) {
        self.sectionIndex = sectionIndex
        self.questions = questions
    }

    private func calculateResult() -> SectionResult {
        let categoriesScore: [QuestionCategoryScore] = getQuestionsCategory().map { category in
            let questionsInCategory = questions.filter { $0.category == category }
            let score = questionsInCategory.compactMap({ $0.answer }).reduce(0, +) // swiftlint:disable:this trailing_closure
            let avgScore = (Double(score) / Double(questionsInCategory.count)).roundedToTwoPoints()

            return QuestionCategoryScore(categoryName: category, score: score, avergeScore: avgScore)
        }

        switch categoriesScore.compactMap({ $0.score }).reduce(0, +) { // swiftlint:disable:this trailing_closure
        case 0..<25:
            return .init(traumaPossibility: .low, categoriesScore: categoriesScore)
        case 25..<32:
            return .init(traumaPossibility: .medium, categoriesScore: categoriesScore)
        default:
            return .init(traumaPossibility: .high, categoriesScore: categoriesScore)
        }
    }

    private func getQuestionsCategory() -> [QuestionCategory] {
        switch self.sectionIndex {
        case 0:
            return [.intrusion, .avoidance, .negativeChanges, .increasedArousal]
        case 1:
            return [.empatheticConcern, .personalSuffering, .perspectiveIssues]
        case 2:
            return [.cognitiveRestructuring, .resolutionAcceptance, .selfComparisonProblems, .guiltBlame, .denial]
        default:
            return []
        }
    }

    var isCompleted: Bool {
        result.categoriesScore.allSatisfy { !$0.avergeScore.isNaN }
    }
}

// MARK: Fixtures

extension SurveySection {
    static func fixture() -> SurveySection {
        .init(sectionIndex: 1, questions: Question.fixtureList())
    }

    static func fixtureList(_ count: Int = 3) -> [SurveySection] {
        Array(repeating: .fixture(), count: count)
    }
}
