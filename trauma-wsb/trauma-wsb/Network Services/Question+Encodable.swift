//
//  Question+Encodable.swift
//  trauma
//
//  Created by Marcin Klisz on 19/05/2025.
//

import Foundation

extension Question: Encodable {
    private enum CodingKeys: String, CodingKey {
        case id
        case value
        case respondTime
    }
    func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(questionId+1, forKey: .id)
        try container.encode(answer, forKey: .value)
        try container.encode(Int(responseTime), forKey: .respondTime)
    }
}
