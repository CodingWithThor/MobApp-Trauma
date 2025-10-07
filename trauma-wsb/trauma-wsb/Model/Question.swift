//
//  Question.swift
//  trauma
//
//  Created by Marcin Klisz on 26/03/2025.
//

import Foundation
import SwiftData

@Model
class Question: Hashable, Identifiable, Equatable {
    var questionId: Int
    var answer: Int
    var responseTime: TimeInterval
    var sectionIndex: Int
    var id: UUID
    var category: QuestionCategory

    init(questionId: Int, answer: Int, responseTime: TimeInterval, sectionIndex: Int, id: UUID, category: QuestionCategory) {
        self.questionId = questionId
        self.answer = answer
        self.responseTime = responseTime
        self.sectionIndex = sectionIndex
        self.id = id
        self.category = category
    }
}

// MARK: FIXTURES

extension Question {
    static func fixture() -> Question {
        .init(
            questionId: Int.random(in: 0..<17),
            answer: Int.random(in: 0..<5),
            responseTime: 10.2,
            sectionIndex: 1,
            id: UUID(),
            category: .avoidance)
    }
    static func fixtureList(quantity: Int = 10) -> [Question] {
        Array(repeating: .fixture(), count: quantity)
    }
}
