public import JSON

extension `WP Travel`.Pricing.Category {
    @frozen public struct Per: RawRepresentable, Hashable, Sendable {
        public let rawValue: Swift.String

        public init(rawValue: Swift.String) {
            self.rawValue = rawValue
        }
    }
}

extension `WP Travel`.Pricing.Category.Per {
    public static let person = Self(rawValue: "person")
    public static let group = Self(rawValue: "group")
}

extension `WP Travel`.Pricing.Category.Per: JSON.Coded {}
