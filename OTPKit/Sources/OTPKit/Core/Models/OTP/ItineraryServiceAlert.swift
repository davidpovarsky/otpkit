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

/// Provider text and optional validity bounds for one service update.
/// Validity is not a publication timestamp or a severity assessment.
public struct ItineraryServiceAlert: Codable, Hashable, Sendable, Identifiable {
    public let id: String
    public let title: String?
    public let message: String?
    public let validFrom: Date?
    public let validUntil: Date?

    public init(
        id: String,
        title: String? = nil,
        message: String? = nil,
        validFrom: Date? = nil,
        validUntil: Date? = nil
    ) {
        self.id = id
        self.title = title
        self.message = message
        self.validFrom = validFrom
        self.validUntil = validUntil
    }

    var displayTitle: String? { Self.nonblank(title) }
    var displayMessage: String? { Self.nonblank(message) }

    var isDisplayable: Bool {
        Self.nonblank(id) != nil && (displayTitle != nil || displayMessage != nil)
    }

    var hasInvalidValidity: Bool {
        if let validFrom, !validFrom.timeIntervalSinceReferenceDate.isFinite { return true }
        if let validUntil, !validUntil.timeIntervalSinceReferenceDate.isFinite { return true }
        if let validFrom, let validUntil { return validUntil < validFrom }
        return false
    }

    /// Both finite, ordered bounds are required. Missing bounds stay unknown.
    var validityInterval: DateInterval? {
        guard !hasInvalidValidity, let validFrom, let validUntil else { return nil }
        return DateInterval(start: validFrom, end: validUntil)
    }

    private static func nonblank(_ value: String?) -> String? {
        guard let text = value?.trimmingCharacters(in: .whitespacesAndNewlines),
              !text.isEmpty else { return nil }
        return text
    }
}

/// Distinguishes a complete collection (including an explicit empty response)
/// from unavailable or partial provider data. A nil itinerary field preserves
/// providers that do not implement this contract.
public struct ItineraryServiceAlerts: Codable, Hashable, Sendable {
    public let alerts: [ItineraryServiceAlert]
    public let isComplete: Bool

    public init(alerts: [ItineraryServiceAlert], isComplete: Bool) {
        self.alerts = alerts
        self.isComplete = isComplete
    }

    /// Preserves provider order and never chooses between conflicting identities.
    /// Invalid or conflicting data cannot turn into an apparently complete empty list.
    var displayData: ItineraryServiceAlerts {
        var order: [String] = []
        var unique: [String: ItineraryServiceAlert] = [:]
        var rejected: Set<String> = []
        var complete = isComplete

        for alert in alerts {
            guard alert.isDisplayable else {
                rejected.insert(alert.id)
                complete = false
                continue
            }
            if alert.hasInvalidValidity { complete = false }
            if let previous = unique[alert.id] {
                if previous != alert {
                    rejected.insert(alert.id)
                    complete = false
                }
            } else {
                order.append(alert.id)
                unique[alert.id] = alert
            }
        }

        return ItineraryServiceAlerts(
            alerts: order.filter { !rejected.contains($0) }.compactMap { unique[$0] },
            isComplete: complete
        )
    }
}
