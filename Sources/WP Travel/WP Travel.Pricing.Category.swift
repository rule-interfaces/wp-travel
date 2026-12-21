public import Cardinal
public import Coder
public import Decimal
public import JSON
public import JSON_Tagged
public import Tagged

extension `WP Travel`.Pricing {
    @frozen public struct Category: Hashable, Sendable {
        public var id: ID?
        public var per: Per?
        public var regular: Decimal.Format128?
        public var sale: Swift.Bool
        public var reduced: Decimal.Format128?

        public init(id: ID?, per: Per?, regular: Decimal.Format128?, sale: Swift.Bool, reduced: Decimal.Format128?) {
            self.id = id
            self.per = per
            self.regular = regular
            self.sale = sale
            self.reduced = reduced
        }
    }
}

extension `WP Travel`.Pricing.Category {
    public typealias ID = Tagged<`WP Travel`.Pricing.Category, Cardinal>
}

extension `WP Travel`.Pricing.Category: JSON.Coded {
    public static var coder:
        Map<(ID?, Per?, Decimal.Format128?, Swift.Bool, Decimal.Format128?), Self, JSON.Error>.Coder<
            JSON.Object<
                JSON.Optional<ID.Codec>,
                JSON.Optional<Per.Codec>,
                Map<Swift.String, Decimal.Format128?, JSON.Error>.Coder<JSON.String>,
                JSON.Bool,
                Map<Swift.String, Decimal.Format128?, JSON.Error>.Coder<JSON.String>
            >
        >
    {
        let object = JSON.Object(
            JSON.Member("id", JSON.Optional(ID.coder), absent: .some(nil)),
            JSON.Member("price_per", JSON.Optional(Per.coder), absent: .some(nil)),
            JSON.Member("regular_price", `WP Travel`.amount),
            JSON.Member("is_sale", Swift.Bool.coder),
            JSON.Member("sale_price", `WP Travel`.amount)
        )
        return Map.Coder(upstream: object, forward: Self.init(fields:), backward: { (category: borrowing Self) throws(JSON.Error) in category.fields })
    }

    init(fields: consuming (ID?, Per?, Decimal.Format128?, Swift.Bool, Decimal.Format128?)) throws(JSON.Error) {
        let (id, per, regular, sale, reduced) = fields
        self.init(id: id, per: per, regular: regular, sale: sale, reduced: reduced)
    }

    var fields: (ID?, Per?, Decimal.Format128?, Swift.Bool, Decimal.Format128?) {
        (id, per, regular, sale, reduced)
    }
}
