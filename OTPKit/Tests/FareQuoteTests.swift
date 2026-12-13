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
import Testing
@testable import OTPKit

struct FareQuoteTests {
    private func quote(
        id: String = "regular:single",
        amount: Decimal = 0,
        category: String = "regular",
        categoryName: String = "Regular",
        currency: String = "ILS",
        product: String = "Single ride"
    ) -> FareQuote {
        FareQuote(
            id: id,
            amount: amount,
            currencyCode: currency,
            productName: product,
            riderCategoryID: category,
            riderCategoryName: categoryName
        )
    }

    @Test("Legacy itinerary payloads have unknown prices, not zero prices")
    func legacyItineraryHasNoFares() throws {
        let data = Data(#"{"duration":600,"startTime":0,"endTime":600,"walkTime":0,"transitTime":600,"waitingTime":0,"walkDistance":0,"walkLimitExceeded":false,"elevationLost":0,"elevationGained":0,"transfers":0,"legs":[]}"#.utf8)
        let itinerary = try JSONDecoder().decode(Itinerary.self, from: data)
        #expect(itinerary.fareQuotes == nil)
        #expect(itinerary.duration == 600)
    }

    @Test("Fare amounts retain explicit zero and exact decimal values in Codable")
    func fareRoundTrip() throws {
        let paid = quote(amount: try #require(Decimal(string: "5.36", locale: Locale(identifier: "en_US_POSIX"))))
        let free = quote(id: "eligible:single", category: "eligible", categoryName: "Eligible profile")
        let itinerary = Itinerary(
            duration: 600,
            startTime: Date(timeIntervalSinceReferenceDate: 0),
            endTime: Date(timeIntervalSinceReferenceDate: 600),
            walkTime: 0,
            transitTime: 600,
            waitingTime: 0,
            walkDistance: 0,
            transfers: 0,
            legs: [],
            fareQuotes: [paid, free]
        )
        let decoded = try JSONDecoder().decode(Itinerary.self, from: JSONEncoder().encode(itinerary))
        #expect(decoded.fareQuotes == [paid, free])
        #expect(FareQuoteProfile.make(from: decoded.fareQuotes ?? []).count == 2)
    }

    @Test("Invalid prices and labels are omitted without manufacturing free fares")
    func invalidQuotesAreOmitted() {
        let quotes = [
            quote(id: "negative", amount: -1),
            quote(id: "nan", amount: .nan),
            quote(id: "currency", currency: ""),
            quote(id: "category", categoryName: "  "),
            quote(id: "product", product: "\n")
        ]
        #expect(FareQuoteProfile.make(from: quotes).isEmpty)
        #expect(FareQuoteProfile.make(from: []).isEmpty)
        #expect(FareQuoteProfile.make(from: [quote()]).first?.quotes.first?.amount == 0)
    }

    @Test("Profile and product order follow the provider without combining prices")
    func profileOrderAndDeduplication() {
        let daily = quote(id: "regular:daily", amount: 17, product: "Daily")
        let single = quote(amount: 8)
        let other = quote(id: "other:single", amount: 4, category: "other", categoryName: "Other profile")
        let profiles = FareQuoteProfile.make(from: [daily, other, single, daily])
        #expect(profiles.map(\.id) == ["regular", "other"])
        #expect(profiles.first?.quotes.map(\.id) == ["regular:daily", "regular:single"])
        #expect(profiles.first?.quotes.map(\.amount) == [17, 8])
    }

    @Test("Conflicting price identifiers are omitted even if an earlier value recurs")
    func conflictingQuoteIsNotChosenArbitrarily() {
        let daily = quote(id: "regular:daily", amount: 17, product: "Daily")
        let profiles = FareQuoteProfile.make(from: [
            quote(amount: 8), quote(amount: 9), quote(amount: 8), daily
        ])
        #expect(profiles.first?.quotes == [daily])
    }

    @Test("Conflicting category names cannot select an arbitrary passenger profile")
    func conflictingCategoryIsOmitted() {
        let other = quote(id: "other:single", amount: 4, category: "other", categoryName: "Other profile")
        let profiles = FareQuoteProfile.make(from: [
            quote(), quote(id: "regular:daily", categoryName: "Different eligibility"), other
        ])
        #expect(profiles.map(\.id) == ["other"])
    }
}
