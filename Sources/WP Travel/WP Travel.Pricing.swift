public import Cardinal
public import Coder
public import JSON
public import JSON_Tagged
public import Tagged

extension `WP Travel` {
    @frozen public struct Pricing: Hashable, Sendable {
        public var id: ID
        public var title: Swift.String
        public var minimum: Cardinal?
        public var maximum: Cardinal?
        public var categories: [`WP Travel`.Pricing.Category]
        public var extras: [`WP Travel`.Extra.ID]

        public init(
            id: ID,
            title: Swift.String,
            minimum: Cardinal? = nil,
            maximum: Cardinal? = nil,
            categories: [`WP Travel`.Pricing.Category],
            extras: [`WP Travel`.Extra.ID] = []
        ) {
            self.id = id
            self.title = title
            self.minimum = minimum
            self.maximum = maximum
            self.categories = categories
            self.extras = extras
        }
    }
}

extension `WP Travel`.Pricing {
    public typealias ID = Tagged<`WP Travel`.Pricing, Cardinal>
}

extension `WP Travel`.Pricing: JSON.Coded {
    public static var coder:
        Map<(ID, Swift.String, Cardinal?, Cardinal?, [`WP Travel`.Pricing.Category], [`WP Travel`.Extra.ID]), Self, JSON.Error>.Coder<
            JSON.Object<
                ID.Codec,
                JSON.String,
                JSON.Optional<Cardinal.Codec>,
                JSON.Optional<Cardinal.Codec>,
                JSON.Array<`WP Travel`.Pricing.Category.Codec>,
                Map<[Swift.String], [`WP Travel`.Extra.ID], JSON.Error>.Coder<JSON.Array<JSON.String>>
            >
        >
    {
        let object = JSON.Object(
            JSON.Member("id", ID.coder),
            JSON.Member("title", JSON.String()),
            JSON.Member("min_pax", JSON.Optional(Cardinal.coder), absent: .some(nil)),
            JSON.Member("max_pax", JSON.Optional(Cardinal.coder), absent: .some(nil)),
            JSON.Member("categories", JSON.Array(`WP Travel`.Pricing.Category.coder)),
            JSON.Member("trip_extras", `WP Travel`.extras, absent: .some([]))
        )
        return Map.Coder(upstream: object, forward: Self.init(fields:), backward: { (pricing: borrowing Self) throws(JSON.Error) in pricing.fields })
    }

    init(fields: consuming (ID, Swift.String, Cardinal?, Cardinal?, [`WP Travel`.Pricing.Category], [`WP Travel`.Extra.ID])) throws(JSON.Error) {
        let (id, title, minimum, maximum, categories, extras) = fields
        self.init(id: id, title: title, minimum: minimum, maximum: maximum, categories: categories, extras: extras)
    }

    var fields: (ID, Swift.String, Cardinal?, Cardinal?, [`WP Travel`.Pricing.Category], [`WP Travel`.Extra.ID]) {
        (id, title, minimum, maximum, categories, extras)
    }
}
