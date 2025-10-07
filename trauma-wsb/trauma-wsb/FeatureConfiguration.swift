//
//  FeatureConfiguration.swift
//  trauma
//
//  Created by Marcin Klisz on 02/06/2025.
//

import Foundation

protocol FeatureConfiguration {
    var surveyDayLimitEnabled: Bool { get }
}

struct DefaultFeatureConfiguration: FeatureConfiguration {
    var surveyDayLimitEnabled: Bool = false
}
