//
//  Survey+Encodable.swift
//  trauma
//
//  Created by Marcin Klisz on 19/05/2025.
//

import Foundation

extension Survey: Encodable {
    private enum CodingKeys: String, CodingKey {
        case personalInfo
        case sections
        case additional
    }
    func encode(to encoder: any Encoder) throws {
        let metadata = DeviceMetaData()
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(personalInfo, forKey: .personalInfo)
        try container.encode(sections, forKey: .sections)
        try container.encode(metadata, forKey: .additional)
    }
}
