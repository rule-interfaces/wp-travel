internal import Coder_Macros
public import ISO_4217
internal import JSON
internal import JSON_ISO_4217
internal import JSON_Macros

extension `WP Travel` {
    @Coded
    @frozen public struct Localized: Hashable, Sendable {
        public var currency: ISO.`4217`.Code
        @Named("trip_data") public var trip: `WP Travel`.Trip

        public init(currency: ISO.`4217`.Code, trip: `WP Travel`.Trip) {
            self.currency = currency
            self.trip = trip
        }
    }
}
