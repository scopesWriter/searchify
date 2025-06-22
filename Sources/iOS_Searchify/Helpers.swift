//
//  File.swift
//  iOS_Searchify
//
//  Created by Bishoy Badie on 22/06/2025.
//

import SwiftUI

extension Locale {
    static var isRightToLeft: Bool {
        if #available(iOS 16.0, *) {
            let languageCode = Locale.current.language.languageCode?.identifier ?? "en"
            let direction = Locale.Language(identifier: languageCode).characterDirection
            return direction == .rightToLeft
        } else {
            let legacyCode = Locale.current.languageCode ?? "en"
            let direction = Locale.characterDirection(forLanguage: legacyCode)
            return direction == .rightToLeft
        }
    }
}
