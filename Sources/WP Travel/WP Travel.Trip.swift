internal import Coder_Macros
internal import JSON
internal import JSON_Macros

extension `WP Travel` {
    @Coded
    @frozen public struct Trip: Hashable, Sendable {
        public var pricings: [`WP Travel`.Pricing]
        public var dates: [`WP Travel`.Date]?

        public init(pricings: [`WP Travel`.Pricing], dates: [`WP Travel`.Date]?) {
            self.pricings = pricings
            self.dates = dates
        }
    }
}
