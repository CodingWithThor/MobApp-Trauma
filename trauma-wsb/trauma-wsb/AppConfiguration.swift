//
//  AppConfiguration.swift
//  trauma
//
//  Created by Marcin Klisz on 02/06/2025.
//

import Foundation

class AppConfiguration {
    let featuresConfiguration: FeatureConfiguration

    static let shared = AppConfiguration()

    private init() {
        self.featuresConfiguration = DefaultFeatureConfiguration()
    }
}
