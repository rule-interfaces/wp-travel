public import JSON

extension `WP Travel`.Date {
    @frozen public struct Years: RawRepresentable, Hashable, Sendable {
        public let rawValue: Swift.String

        public init(rawValue: Swift.String) {
            self.rawValue = rawValue
        }
    }
}

extension `WP Travel`.Date.Years {
    public static let every = Self(rawValue: "every_year")
}

extension `WP Travel`.Date.Years: JSON.Coded {}
