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

struct FareQuotesView: View {
    let quotes: [FareQuote]

    @State private var selectedProfileID: String?

    var body: some View {
        let profiles = FareQuoteProfile.make(from: quotes)
        let profile = profiles.first { $0.id == selectedProfileID } ?? profiles.first

        if let profile {
            VStack(alignment: .leading, spacing: 12) {
                Text(OTPLoc("fares.ticket_prices", comment: "Heading for provider-supplied ticket prices"))
                    .font(.headline)
                    .accessibilityAddTraits(.isHeader)

                if profiles.count > 1 {
                    Picker(
                        OTPLoc("fares.passenger_profile", comment: "Select the passenger category for ticket prices"),
                        selection: Binding(
                            get: { profile.id },
                            set: { selectedProfileID = $0 }
                        )
                    ) {
                        ForEach(profiles) { item in
                            Text(item.name).tag(item.id)
                        }
                    }
                    .pickerStyle(.menu)
                    .accessibilityIdentifier("otp.fares.profile")
                } else {
                    Text(profile.name)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }

                ForEach(profile.quotes) { quote in
                    ViewThatFits(in: .horizontal) {
                        HStack(alignment: .firstTextBaseline) {
                            Text(quote.productName)
                            Spacer(minLength: 12)
                            price(quote)
                        }
                        VStack(alignment: .leading, spacing: 4) {
                            Text(quote.productName)
                            price(quote)
                        }
                    }
                    .accessibilityElement(children: .combine)
                    .accessibilityIdentifier("otp.fares.product.\(quote.id)")
                }
            }
            .padding(16)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(.quaternary, in: RoundedRectangle(cornerRadius: 12))
            .accessibilityElement(children: .contain)
            .accessibilityIdentifier("otp.fares")
        }
    }

    private func price(_ quote: FareQuote) -> some View {
        Text(quote.amount, format: .currency(code: quote.currencyCode))
            .fontWeight(.semibold)
            .fixedSize(horizontal: true, vertical: false)
    }
}
