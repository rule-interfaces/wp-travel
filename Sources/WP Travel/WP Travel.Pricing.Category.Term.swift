internal import Coder_Macros
internal import JSON
internal import JSON_Macros

extension `WP Travel`.Pricing.Category {
    @Coded
    @frozen public struct Term: Hashable, Sendable {
        public var title: Swift.String

        public init(title: Swift.String) {
            self.title = title
        }
    }
}
