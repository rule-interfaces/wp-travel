public import JSON

extension `WP Travel` {
    @frozen public struct Choice: RawRepresentable, Hashable, Sendable {
        public let rawValue: Swift.String

        public init(rawValue: Swift.String) {
            self.rawValue = rawValue
        }
    }
}

extension `WP Travel`.Choice {
    public static let yes = Self(rawValue: "yes")
    public static let no = Self(rawValue: "no")
}

extension `WP Travel`.Choice: JSON.Coded {}
