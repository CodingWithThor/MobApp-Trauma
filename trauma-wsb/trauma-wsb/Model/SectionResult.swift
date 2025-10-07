//
//  SectionResult.swift
//  trauma
//
//  Created by Mateusz Piernicki on 22/05/2025.
//

import Foundation
import SwiftData

@Model
class SectionResult: Equatable, Hashable {
    enum TraumaPossibility: String, Equatable, Codable {
        case low = "section_score_low" // swiftlint:disable:this identifier_name
        case medium = "section_score_medium"
        case high = "section_score_high"

        var id: Int {
            self.hashValue
        }
    }
    var traumaPossibility: TraumaPossibility
    var categoriesScore: [QuestionCategoryScore]

    init(traumaPossibility: TraumaPossibility, categoriesScore: [QuestionCategoryScore]) {
        self.traumaPossibility = traumaPossibility
        self.categoriesScore = categoriesScore
    }
}

// MARK: Fixtures

extension SectionResult {
    static func fixture() -> SectionResult {
        .init(
            traumaPossibility: .medium,
            categoriesScore: QuestionCategoryScore.fixtureList()
        )
    }
}
