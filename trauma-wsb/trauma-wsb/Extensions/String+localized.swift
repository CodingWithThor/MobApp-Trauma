//
//  String+localized.swift
//  trauma
//
//  Created by Marcin Klisz on 22/02/2025.
//

import Foundation

extension String {
    func localized(comment: String = "") -> String {
        return NSLocalizedString(self, comment: comment)
    }
}
