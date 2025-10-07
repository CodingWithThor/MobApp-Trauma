//
//  HomeScreen+VIewModel.swift
//  trauma
//
//  Created by Marcin Klisz on 31/05/2025.
//

import SwiftUI

extension HomeScreen {
    @MainActor
    @Observable
    class ViewModel {
        var storedSurveys: [Survey]
        private let persistenceCoordinator: PersistenceCoordinator
        private var beginContiniuationFlow: Bool

        init(persistenceCoordinator: PersistenceCoordinator) {
            self.persistenceCoordinator = persistenceCoordinator
            self.storedSurveys = []
            self.beginContiniuationFlow = false
            loadSurveys()
        }

        var canDisplayConsistencyBadge: Bool {
            storedSurveys.filter { $0.isCompleted && $0.startDate.timeIntervalSinceNow > -30.days }.count >= 2
        }

        var disclaimerConfiguration: String? {
            guard surveyLimitExceeded else { return nil }
            return "home_screen_limit_exceed_label"
        }

        var surveyLimitExceeded: Bool {
            let fullDayTimeStamp = Calendar.current.date(byAdding: .day, value: -1, to: Date())!
            return storedSurveys.filter {
                    $0.isCompleted && $0.startDate > fullDayTimeStamp
            }.count >= 1 && AppConfiguration.shared.featuresConfiguration.surveyDayLimitEnabled
        }

        var canPresentContiniueButton: Bool {
            storedSurveys.filter { $0.canBeContinued }.first != nil
        }

        func navigateToSurveyScreen(isContiniuation: Bool) {
            beginContiniuationFlow = isContiniuation
        }

        func performCleanUpAndRefresh() {
            loadSurveys()
        }

        var surveyModel: SurveyViewModel {
            if beginContiniuationFlow {
                let survey = storedSurveys.filter { $0.canBeContinued }.first
                return SurveyViewModel(persitenceCoordinator: persistenceCoordinator, survey: survey)
            } else {
                return SurveyViewModel(persitenceCoordinator: persistenceCoordinator)
            }
        }

        var surveyResults: Survey? {
            storedSurveys.filter({ $0.isCompleted }).first // swiftlint:disable:this trailing_closure
        }

        func loadSurveys() {
            do {
                self.storedSurveys = try persistenceCoordinator.getSurveys(from: 30)
            } catch {
                print("Failed to load survey from database: \(error.localizedDescription)")
            }
        }
    }
}
