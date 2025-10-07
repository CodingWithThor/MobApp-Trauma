//
//  PreviewModelContainer.swift
//  trauma
//
//  Created by Mateusz Piernicki on 22/05/2025.
//

import Foundation
import SwiftData
import SwiftUI

struct MockDataContainer {
    @MainActor
    static func mockContainer() -> ModelContainer {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try? ModelContainer(for: Survey.self, configurations: config)
        guard let container else {
            fatalError("Could not create mock container")
        }
        return container
    }

    @MainActor static func mockModelContext() -> ModelContext {
        mockContainer().mainContext
    }
}
