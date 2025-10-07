//
//  QuestionCategory.swift
//  trauma
//
//  Created by Mateusz Piernicki on 22/05/2025.
//

import Foundation

enum QuestionCategory: String, CaseIterable, Codable {
    case intrusion = "question_category_intrusion"
    case avoidance = "question_category_avoidance"
    case negativeChanges = "question_category_negative_changes"
    case increasedArousal = "question_category_increased_arousal"
    case empatheticConcern = "question_category_empathetic_concern"
    case personalSuffering = "question_category_personal_suffering"
    case perspectiveIssues = "question_category_perspective_issues"
    case cognitiveRestructuring = "question_category_cognitive_restructuring"
    case resolutionAcceptance = "question_category_resolution_acceptance"
    case selfComparisonProblems = "question_category_self_comparison_problems"
    case guiltBlame = "question_category_guilt_blame"
    case denial = "question_category_denial"

    var localized: String {
        self.rawValue.localized()
    }
}

extension QuestionCategory {
    var description: String {
        "\(self.rawValue)_description"
    }

    var descriptionLocalized: String {
        description.localized()
    }
}
