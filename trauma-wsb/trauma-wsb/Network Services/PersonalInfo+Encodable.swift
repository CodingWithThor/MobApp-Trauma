//
//  PersonalInfo+Encodable.swift
//  trauma
//
//  Created by Marcin Klisz on 19/05/2025.
//

import Foundation

extension PersonalInfo: Encodable {
    enum CodingKeys: String, CodingKey {
        case profession = "occupation"
        case voivodeship
    }

    func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(profession, forKey: .profession)
        try container.encode(voivodeship, forKey: .voivodeship)
    }
}
