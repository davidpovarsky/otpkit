/*
 * Copyright (C) Open Transit Software Foundation
 *
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *      http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

import Foundation

/// A provider-supplied price for one fare product and passenger category.
/// An absent quote is unknown, not a zero-priced journey. Amounts are major
/// currency units and must not be summed across products or passenger categories.
public struct FareQuote: Codable, Hashable, Sendable, Identifiable {
    public let id: String
    public let amount: Decimal
    public let currencyCode: String
    public let productName: String
    public let riderCategoryID: String
    public let riderCategoryName: String

    public init(
        id: String,
        amount: Decimal,
        currencyCode: String,
        productName: String,
        riderCategoryID: String,
        riderCategoryName: String
    ) {
        self.id = id
        self.amount = amount
        self.currencyCode = currencyCode
        self.productName = productName
        self.riderCategoryID = riderCategoryID
        self.riderCategoryName = riderCategoryName
    }

    var isDisplayable: Bool {
        let labels = [id, productName, riderCategoryID, riderCategoryName]
        return !amount.isNaN && amount >= 0
            && currencyCode.utf8.count == 3
            && currencyCode.utf8.allSatisfy { (65...90).contains($0) }
            && labels.allSatisfy { !$0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }
    }
}

/// Stable provider order, without guessing which passenger category applies.
struct FareQuoteProfile: Identifiable {
    let id: String
    let name: String
    let quotes: [FareQuote]

    static func make(from quotes: [FareQuote]) -> [FareQuoteProfile] {
        var orderedIDs: [String] = []
        var unique: [String: FareQuote] = [:]
        var conflictingIDs: Set<String> = []
        var categoryNames: [String: String] = [:]
        var conflictingCategories: Set<String> = []

        for quote in quotes where quote.isDisplayable {
            if let name = categoryNames[quote.riderCategoryID], name != quote.riderCategoryName {
                conflictingCategories.insert(quote.riderCategoryID)
            } else {
                categoryNames[quote.riderCategoryID] = quote.riderCategoryName
            }
            if let previous = unique[quote.id] {
                if previous != quote {
                    conflictingIDs.insert(quote.id)
                }
            } else {
                orderedIDs.append(quote.id)
                unique[quote.id] = quote
            }
        }

        var categoryOrder: [String] = []
        var grouped: [String: [FareQuote]] = [:]
        for id in orderedIDs where !conflictingIDs.contains(id) {
            guard let quote = unique[id],
                  !conflictingCategories.contains(quote.riderCategoryID) else { continue }
            if grouped[quote.riderCategoryID] == nil {
                categoryOrder.append(quote.riderCategoryID)
            }
            grouped[quote.riderCategoryID, default: []].append(quote)
        }

        return categoryOrder.compactMap { id in
            guard let name = categoryNames[id], let products = grouped[id] else { return nil }
            return FareQuoteProfile(id: id, name: name, quotes: products)
        }
    }
}
