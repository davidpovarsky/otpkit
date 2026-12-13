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

import SwiftUI

struct ItineraryServiceAlertsView: View {
    let serviceAlerts: ItineraryServiceAlerts

    @Environment(\.locale) private var locale

    var body: some View {
        let data = serviceAlerts.displayData

        if !data.isComplete || !data.alerts.isEmpty {
            VStack(alignment: .leading, spacing: 12) {
                Text(OTPLoc("service_updates.title", comment: "Heading for provider service updates"))
                    .font(.headline)
                    .accessibilityAddTraits(.isHeader)

                ForEach(data.alerts) { alert in
                    VStack(alignment: .leading, spacing: 6) {
                        if let title = alert.displayTitle {
                            Text(title).font(.subheadline.weight(.semibold))
                        }
                        if let message = alert.displayMessage {
                            Text(message).font(.subheadline)
                        }
                        if let interval = alert.validityInterval {
                            Text(validityText(interval))
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .accessibilityElement(children: .combine)
                    .accessibilityIdentifier("otp.service_alerts.item.\(alert.id)")
                }

                if !data.isComplete {
                    Text(OTPLoc(
                        data.alerts.isEmpty ? "service_updates.unavailable" : "service_updates.partial",
                        comment: "Service update collection is unavailable or incomplete"
                    ))
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .accessibilityIdentifier("otp.service_alerts.notice")
                }
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(.quaternary, in: RoundedRectangle(cornerRadius: 12))
            .accessibilityElement(children: .contain)
            .accessibilityIdentifier("otp.service_alerts")
        }
    }

    private func validityText(_ interval: DateInterval) -> String {
        let style = Date.FormatStyle(date: .abbreviated, time: .shortened).locale(locale)
        return OTPLoc(
            "service_updates.in_effect",
            comment: "Start and end of a supplied service update validity interval",
            interval.start.formatted(style),
            interval.end.formatted(style)
        )
    }
}
