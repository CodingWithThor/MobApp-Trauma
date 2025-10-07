//
//  MockPersistenceCoordinator.swift
//  trauma
//
//  Created by Marcin Klisz on 31/05/2025.
//

import Foundation


class MockPersistenceCoordinator: DefaultPersistenceCoordinator {
    init() {
        super.init(context: MockDataContainer.mockModelContext())
    }
}
