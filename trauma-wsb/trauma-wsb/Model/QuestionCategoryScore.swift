//
//  QuestionCategoryScore.swift
//  trauma
//
//  Created by Mateusz Piernicki on 22/05/2025.
//

import Foundation
import SwiftData

@Model
class QuestionCategoryScore: Hashable, Equatable {
    var categoryName: QuestionCategory
    var score: Int
    var avergeScore: Double

    init(categoryName: QuestionCategory, score: Int, avergeScore: Double) {
        self.categoryName = categoryName
        self.score = score
        self.avergeScore = avergeScore
    }
}

// MARK: Fixtures

extension QuestionCategoryScore {
    static func fixtureList() -> [QuestionCategoryScore] {
        [
            .init(categoryName: .denial, score: 4, avergeScore: 4.3),
            .init(categoryName: .increasedArousal, score: 2, avergeScore: 2.3),
            .init(categoryName: .negativeChanges, score: 54, avergeScore: 3.44),
            .init(
                categoryName: .increasedArousal, score: 54, avergeScore: 3.44),
            .init(categoryName: .negativeChanges, score: 54, avergeScore: 3.44)
        ]
    }

    static func fixture() -> QuestionCategoryScore {
        .init(categoryName: .avoidance, score: 4, avergeScore: 4.3)
    }
}
