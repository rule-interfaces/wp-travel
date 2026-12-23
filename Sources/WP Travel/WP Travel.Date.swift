public import Cardinal
public import Coder
public import ISO_8601_1
public import JSON
public import JSON_ISO_8601
public import JSON_Tagged
public import Tagged

extension `WP Travel` {
    @frozen public struct Date: Hashable, Sendable {
        public var id: ID?
        public var title: Swift.String?
        public var start: ISO.`8601`.`1`.CalendarDate
        public var end: ISO.`8601`.`1`.CalendarDate
        public var pricings: [`WP Travel`.Pricing.ID]
        public var recurring: Swift.Bool
        public var years: Years?
        public var months: Months?

        public init(
            id: ID?,
            title: Swift.String?,
            start: ISO.`8601`.`1`.CalendarDate,
            end: ISO.`8601`.`1`.CalendarDate,
            pricings: [`WP Travel`.Pricing.ID],
            recurring: Swift.Bool,
            years: Years?,
            months: Months?
        ) {
            self.id = id
            self.title = title
            self.start = start
            self.end = end
            self.pricings = pricings
            self.recurring = recurring
            self.years = years
            self.months = months
        }
    }
}

extension `WP Travel`.Date {
    public typealias ID = Tagged<`WP Travel`.Date, Cardinal>
}

extension `WP Travel`.Date: JSON.Coded {
    public static var coder:
        Map<
            (ID?, Swift.String?, ISO.`8601`.`1`.CalendarDate, ISO.`8601`.`1`.CalendarDate, [`WP Travel`.Pricing.ID], Swift.Bool, Years?, Months?),
            Self,
            JSON.Error
        >.Coder<
            JSON.Object<
                JSON.Optional<ID.Codec>,
                JSON.Optional<JSON.String>,
                ISO.`8601`.`1`.CalendarDate.Codec,
                ISO.`8601`.`1`.CalendarDate.Codec,
                Map<Swift.String, [`WP Travel`.Pricing.ID], JSON.Error>.Coder<JSON.String>,
                JSON.Bool,
                JSON.Optional<Years.Codec>,
                JSON.Optional<Months.Codec>
            >
        >
    {
        let object = JSON.Object(
            JSON.Member("id", JSON.Optional(ID.coder), absent: .some(nil)),
            JSON.Member("title", JSON.Optional(JSON.String()), absent: .some(nil)),
            JSON.Member("start_date", ISO.`8601`.`1`.CalendarDate.coder),
            JSON.Member("end_date", ISO.`8601`.`1`.CalendarDate.coder),
            JSON.Member("pricing_ids", Self.identifiers),
            JSON.Member("is_recurring", Swift.Bool.coder),
            JSON.Member("years", JSON.Optional(Years.coder), absent: .some(nil)),
            JSON.Member("months", JSON.Optional(Months.coder), absent: .some(nil))
        )
        return Map.Coder(upstream: object, forward: Self.init(fields:), backward: { (date: borrowing Self) throws(JSON.Error) in date.fields })
    }

    init(fields: consuming (ID?, Swift.String?, ISO.`8601`.`1`.CalendarDate, ISO.`8601`.`1`.CalendarDate, [`WP Travel`.Pricing.ID], Swift.Bool, Years?, Months?)) throws(JSON.Error) {
        let (id, title, start, end, pricings, recurring, years, months) = fields
        self.init(id: id, title: title, start: start, end: end, pricings: pricings, recurring: recurring, years: years, months: months)
    }

    var fields: (ID?, Swift.String?, ISO.`8601`.`1`.CalendarDate, ISO.`8601`.`1`.CalendarDate, [`WP Travel`.Pricing.ID], Swift.Bool, Years?, Months?) {
        (id, title, start, end, pricings, recurring, years, months)
    }

    static var identifiers: Map<Swift.String, [`WP Travel`.Pricing.ID], JSON.Error>.Coder<JSON.String> {
        JSON.String().map(
            to: { (text: Swift.String) throws(JSON.Error) -> [`WP Travel`.Pricing.ID] in
                var ids: [`WP Travel`.Pricing.ID] = []
                for part in text.split(separator: ",") {
                    let words = part.split(whereSeparator: \.isWhitespace)
                    guard words.count == 1, let number = Swift.UInt(words[0]) else {
                        throw .typeMismatch(expected: "pricing ids joined by commas", got: "\"\(text)\"")
                    }
                    ids.append(`WP Travel`.Pricing.ID(Cardinal(number)))
                }
                return ids
            },
            from: { (ids: borrowing [`WP Travel`.Pricing.ID]) throws(JSON.Error) -> Swift.String in
                ids.map { "\($0.underlying)" }.joined(separator: ",")
            }
        )
    }
}
