//
//  Int+TimeInterval.swift
//  trauma
//
//  Created by Marcin Klisz on 27/05/2025.
//

import Foundation

extension Int {
    var days: TimeInterval {
        24.hours
    }

    var minutes: TimeInterval {
        TimeInterval(self * 60)
    }

    var hours: TimeInterval {
        60.minutes
    }
}
