//
//  PersistenceCoordinator.swift
//  trauma
//
//  Created by Mateusz Piernicki on 21/05/2025.
//

import Foundation
import SwiftData

@MainActor
protocol PersistenceCoordinator {
    func getSurveys(from days: Int?) throws -> [Survey]
    func saveSurvey(_ survey: Survey)
    func inserSection(section: SurveySection, for survey: Survey)
    func insertQuestion(_ question: Question, for section: SurveySection)
    func removeSurvey(_ survey: Survey)
}

@MainActor
@Observable
class DefaultPersistenceCoordinator: PersistenceCoordinator {
    var context: ModelContext

    @MainActor
    init(context: ModelContext) {
        self.context = context
    }

    func getSurveys(from days: Int? = nil) throws -> [Survey] {
        var results = [Survey]()

        if let days {
            let thirtyDaysAgo = Calendar.current.date(byAdding: .day, value: -days, to: Date())!
            let descriptor = FetchDescriptor<Survey>(
                predicate: #Predicate { $0.startDate > thirtyDaysAgo },
                sortBy: [SortDescriptor(\.startDate, order: .reverse)])

            results = try context.fetch(descriptor)
        } else {
            results = try context.fetch(FetchDescriptor<Survey>())
        }

        return Array(results)
    }

    func saveSurvey(_ survey: Survey) {
        context.insert(survey)
        try? context.save()
    }

    func deleteSurvey(_ survey: Survey) {
        context.delete(survey)
    }

    func inserSection(section: SurveySection, for survey: Survey) {
        context.insert(section)
        try? context.save()
        survey.sections.append(section)
        try? context.save()
    }

    func insertQuestion(_ question: Question, for section: SurveySection) {
        context.insert(question)
        try? context.save()
        section.questions.append(question)
        try? context.save()
    }

    func removeSurvey(_ survey: Survey) {
        context.delete(survey)
        try? context.save()
    }
}
