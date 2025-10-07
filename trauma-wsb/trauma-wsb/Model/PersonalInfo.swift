//
//  PersonalInfo.swift
//  trauma
//
//  Created by Mateusz Piernicki on 19/05/2025.
//

import Foundation
import SwiftData

@Model
class PersonalInfo {
    var gender: Int
    var profession: String
    var voivodeship: String

    init(gender: Int, profession: String, voivodeship: String) {
        self.gender = gender
        self.profession = profession
        self.voivodeship = voivodeship
    }
}
