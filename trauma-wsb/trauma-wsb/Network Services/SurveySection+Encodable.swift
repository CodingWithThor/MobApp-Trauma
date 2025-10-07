//
//  SurveySection+Encodable.swift
//  trauma
//
//  Created by Marcin Klisz on 19/05/2025.
//

import Foundation

extension SurveySection: Encodable {
    private enum CodingKeys: String, CodingKey {
        case part
        case answers
        case result
    }

    func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(sectionIndex+1, forKey: .part)
        try container.encode(questions, forKey: .answers)
        var resultContainer = container.nestedContainer(keyedBy: IndexKey.self, forKey: .result)
        for (index, value) in result.categoriesScore.enumerated() {
            try resultContainer.encode(value.avergeScore, forKey: IndexKey(index+1))
            }
    }

    struct IndexKey: CodingKey {
        var stringValue: String
        var intValue: Int?

        init(_ index: Int) {
            self.stringValue = String(index)
            self.intValue = index
        }

        init?(stringValue: String) {
            self.stringValue = stringValue
            self.intValue = Int(stringValue)
        }

        init?(intValue: Int) {
            self.stringValue = String(intValue)
            self.intValue = intValue
        }
    }
}
