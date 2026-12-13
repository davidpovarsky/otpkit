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

struct ItineraryServiceAlertTests {
    private let legacyPayload = #"{"duration":600,"startTime":0,"endTime":600,"walkTime":0,"transitTime":600,"waitingTime":0,"walkDistance":0,"walkLimitExceeded":false,"elevationLost":0,"elevationGained":0,"transfers":0,"legs":[]}"#

    @Test("Legacy providers do not gain an invented empty service update collection")
    func legacyItineraryKeepsUnknownAlerts() throws {
        let itinerary = try JSONDecoder().decode(Itinerary.self, from: Data(legacyPayload.utf8))
        #expect(itinerary.serviceAlerts == nil)
        #expect(itinerary.fareQuotes == nil)
        #expect(itinerary.duration == 600)
    }

    @Test("Supplied alert text and validity bounds survive itinerary Codable")
    func suppliedAlertRoundTrip() throws {
        let alert = ItineraryServiceAlert(
            id: "provider:14550568170",
            title: "שינוי זמני",
            message: "התחנה הועברה זמנית",
            validFrom: Date(timeIntervalSinceReferenceDate: 100),
            validUntil: Date(timeIntervalSinceReferenceDate: 200)
        )
        let expected = ItineraryServiceAlerts(alerts: [alert], isComplete: true)
        let itinerary = makeItinerary(expected)
        let decoded = try JSONDecoder().decode(Itinerary.self, from: JSONEncoder().encode(itinerary))
        #expect(decoded.serviceAlerts == expected)
        #expect(decoded.serviceAlerts?.displayData.alerts == [alert])
        #expect(decoded.serviceAlerts?.displayData.isComplete == true)
    }

    @Test("An explicit empty collection remains distinct from unavailable data")
    func emptyAndUnavailableRemainDistinct() throws {
        let empty = ItineraryServiceAlerts(alerts: [], isComplete: true)
        let unavailable = ItineraryServiceAlerts(alerts: [], isComplete: false)
        for expected in [empty, unavailable] {
            let decoded = try JSONDecoder().decode(
                Itinerary.self, from: JSONEncoder().encode(makeItinerary(expected))
            )
            #expect(decoded.serviceAlerts == expected)
        }
        #expect(empty.displayData.isComplete)
        #expect(!unavailable.displayData.isComplete)
        #expect(empty != unavailable)
    }

    @Test("Partial collections retain their useful text and incomplete state")
    func partialDataRetainsNotice() {
        let alert = ItineraryServiceAlert(id: "a", message: "A stop has moved")
        let data = ItineraryServiceAlerts(alerts: [alert], isComplete: false).displayData
        #expect(data.alerts == [alert])
        #expect(!data.isComplete)
        #expect(data.alerts.first?.validityInterval == nil)
    }

    @Test("Identical duplicate identities retain the provider's original order")
    func identicalDuplicatesPreserveOrder() {
        let first = ItineraryServiceAlert(id: "b", title: "Second identifier, first result")
        let second = ItineraryServiceAlert(id: "a", message: "Next result")
        let data = ItineraryServiceAlerts(alerts: [first, second, first], isComplete: true).displayData
        #expect(data.alerts == [first, second])
        #expect(data.isComplete)
    }

    @Test("Conflicting identities stay rejected even when an earlier value recurs")
    func conflictingIdentityCannotManufactureClearStatus() {
        let first = ItineraryServiceAlert(id: "a", title: "First")
        let conflict = ItineraryServiceAlert(id: "a", title: "Different")
        let other = ItineraryServiceAlert(id: "b", title: "Independent")
        let data = ItineraryServiceAlerts(
            alerts: [first, conflict, first, other], isComplete: true
        ).displayData
        #expect(data.alerts == [other])
        #expect(!data.isComplete)
        let allConflicting = ItineraryServiceAlerts(alerts: [first, conflict], isComplete: true).displayData
        #expect(allConflicting.alerts.isEmpty)
        #expect(!allConflicting.isComplete)
    }

    @Test("Invalid text or identity is unavailable information, never a complete empty result")
    func invalidAlertsCannotBecomeAllClear() {
        let blankID = ItineraryServiceAlert(id: " ", title: "Supplied title")
        let blankText = ItineraryServiceAlert(id: "a", title: " \n", message: "\t")
        let valid = ItineraryServiceAlert(id: "a", message: "Valid but conflicting with an unusable item")
        let data = ItineraryServiceAlerts(alerts: [blankID, blankText, valid], isComplete: true).displayData
        #expect(data.alerts.isEmpty)
        #expect(!data.isComplete)
    }

    @Test("Missing, reversed or nonfinite validity cannot invent an active period")
    func validityRequiresBothRealOrderedBounds() {
        let start = Date(timeIntervalSinceReferenceDate: 100)
        let end = Date(timeIntervalSinceReferenceDate: 200)
        let bounded = ItineraryServiceAlert(id: "a", title: "Update", validFrom: start, validUntil: end)
        #expect(bounded.validityInterval?.duration == 100)
        let missing = ItineraryServiceAlert(id: "a", title: "Update", validFrom: start)
        #expect(missing.validityInterval == nil)
        #expect(!missing.hasInvalidValidity)
        let reversed = ItineraryServiceAlert(id: "a", title: "Update", validFrom: end, validUntil: start)
        let nonfinite = ItineraryServiceAlert(
            id: "a", title: "Update",
            validFrom: Date(timeIntervalSinceReferenceDate: .infinity), validUntil: end
        )
        for alert in [reversed, nonfinite] {
            #expect(alert.validityInterval == nil)
            let data = ItineraryServiceAlerts(alerts: [alert], isComplete: true).displayData
            #expect(data.alerts == [alert])
            #expect(!data.isComplete)
        }
    }

    private func makeItinerary(_ alerts: ItineraryServiceAlerts) -> Itinerary {
        Itinerary(
            duration: 600,
            startTime: Date(timeIntervalSinceReferenceDate: 0),
            endTime: Date(timeIntervalSinceReferenceDate: 600),
            walkTime: 0,
            transitTime: 600,
            waitingTime: 0,
            walkDistance: 0,
            transfers: 0,
            legs: [],
            serviceAlerts: alerts
        )
    }
}
