//
//  Double+formattedString.swift
//  trauma
//
//  Created by Marcin Klisz on 25/03/2025.
//

import Foundation

extension Double {
    var formattedString: String {
        String(format: "%.2f", self)
    }
}

extension Double {
    func roundedToTwoPoints() -> Double {
        return (self * 100).rounded() / 100
    }
}
