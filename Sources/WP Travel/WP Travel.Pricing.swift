public import Cardinal
internal import Coder_Macros
internal import JSON
internal import JSON_Macros
internal import JSON_Tagged
public import Tagged

extension `WP Travel` {
    @Coded
    @frozen public struct Pricing: Hashable, Sendable {
        public typealias ID = Tagged<`WP Travel`.Pricing, Cardinal>

        public var id: ID
        public var title: Swift.String
        public var categories: [`WP Travel`.Pricing.Category]

        public init(id: ID, title: Swift.String, categories: [`WP Travel`.Pricing.Category]) {
            self.id = id
            self.title = title
            self.categories = categories
        }
    }
}
