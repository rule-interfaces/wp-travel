public import JSON

extension `WP Travel`.Date {
    @frozen public struct Months: RawRepresentable, Hashable, Sendable {
        public let rawValue: Swift.String

        public init(rawValue: Swift.String) {
            self.rawValue = rawValue
        }
    }
}

extension `WP Travel`.Date.Months {
    public static let every = Self(rawValue: "every_month")
}

extension `WP Travel`.Date.Months: JSON.Coded {}
