//
//  Survey.swift
//  trauma
//
//  Created by Marcin Klisz on 26/03/2025.
//

import Foundation
import SwiftData

@Model
class Survey {
    @Relationship(deleteRule: .cascade)
    var personalInfo: PersonalInfo
    @Relationship(deleteRule: .cascade)
    var sections: [SurveySection] = []
    var startDate: Date

    init(personalInfo: PersonalInfo = PersonalInfo(gender: 0, profession: "", voivodeship: ""),
         sections: [SurveySection] = []) {
        self.personalInfo = personalInfo
        self.sections = sections
        self.startDate = .now
    }

    var isCompleted: Bool {
        sections.count == 3 && sections.allSatisfy(\.isCompleted)
    }

    var canBeContinued: Bool {
        (1...2).contains(sections.count)  && sections.allSatisfy(\.isCompleted)
    }
}


// MARK: Fixtures

extension Survey {
    static func fixture() -> Survey {
        return Survey(personalInfo: .init(gender: 0, profession: "fireman", voivodeship: "pomeranian"),
                      sections: SurveySection.fixtureList())
    }
}
