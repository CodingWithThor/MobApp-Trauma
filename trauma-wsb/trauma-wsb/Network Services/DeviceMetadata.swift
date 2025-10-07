//
//  Metadata.swift
//  trauma
//
//  Created by Marcin Klisz on 18/05/2025.
//

import Foundation
import UIKit

struct DeviceMetaData {
    let deviceId: UUID
    let deviceName: String
    let deviceModel: String
    let deploymentTarget: String
    let language: String
    let systemVersion: String
    let isDarkModeEnabled: Bool
    let screenWidth: CGFloat
    let screenHeight: CGFloat
    let appVersion: String

    init(deviceId: UUID = UUID(),
         deviceName: String = UIDevice.current.name,
         deploymentTarget: String = "17",
         language: String = Locale.current.identifier,
         systemVersion: String = UIDevice.current.systemVersion,
         isDarkModeEnabled: Bool = UITraitCollection.current.userInterfaceStyle == .dark,
         screenWidth: CGFloat = UIScreen.main.bounds.width,
         screenHeight: CGFloat =  UIScreen.main.bounds.height,
         appVersion: String = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "0.0") {
        self.deviceId = deviceId
        self.deviceName = deviceName.components(separatedBy: " ").first ?? deviceName
        self.deviceModel = deviceName.components(separatedBy: " ").first ?? deviceName
        self.deploymentTarget = deploymentTarget
        self.language = language
        self.systemVersion = systemVersion
        self.isDarkModeEnabled = isDarkModeEnabled
        self.screenWidth = screenWidth
        self.screenHeight = screenHeight
        self.appVersion = appVersion
    }
}

extension DeviceMetaData: Encodable {
    enum CodingKeys: CodingKey {
        case deviceId
        case manufacturer
        case brand
        case model
        case sdkVersion
        case appVersion
        case language
        case isDarkMode
        case screenWidth
        case screenHeight
        case screenDensity

    }

    func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(deviceId, forKey: .deviceId)
        try container.encode("Apple", forKey: .manufacturer)
        try container.encode(deviceName, forKey: .brand)
        try container.encode(deviceModel, forKey: .model)
        try container.encode(Int(deploymentTarget), forKey: .sdkVersion)
        try container.encode(appVersion, forKey: .appVersion)
        try container.encode(screenWidth, forKey: .screenWidth)
        try container.encode(screenHeight, forKey: .screenHeight)
        try container.encode(0, forKey: .screenDensity)
        try container.encode(language, forKey: .language)
        try container.encode(isDarkModeEnabled, forKey: .isDarkMode)
    }
}
