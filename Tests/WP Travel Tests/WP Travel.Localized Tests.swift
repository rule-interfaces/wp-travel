import Cardinal
import Decimal
import ISO_4217
import ISO_8601_1
import JSON
import Testing
import WP_Travel

extension `WP Travel`.Localized {
    @Suite
    struct Test {
        @Suite
        struct Unit {}

        @Suite
        struct `Edge Case` {}
    }
}

extension `WP Travel`.Localized.Test.Unit {
    static let object = """
        {"_nonce":"abc","currency":"EUR","currency_symbol":"€","trip_data":{"id":3,"title":"Lakes",\
        "pricings":[\
        {"id":4,"title":"Double &amp; breakfast","max_pax":2,"categories":[\
        {"id":10,"price_per":"person","regular_price":"1200","is_sale":true,"sale_price":"1150.50","default_pax":1,\
        "term_info":{"id":10,"title":"Adult","pax_size":1}}]},\
        {"id":5,"title":"Single","categories":[{"id":10,"price_per":"group","regular_price":"900","is_sale":false,"sale_price":"0"}]}],\
        "dates":[\
        {"id":21,"title":"Spring","years":"every_year","months":"every_month","start_date":"2030-04-06","end_date":"2030-04-13",\
        "is_recurring":false,"pricing_ids":"4,5","trip_time":""},\
        {"id":22,"title":"Weekly","years":"2030,2031","months":"3,4","start_date":"2030-01-01","end_date":"2030-01-08",\
        "is_recurring":true,"pricing_ids":"4"}]}}
        """

    @Test
    func `the object gives the currency, the trip's pricings and its dates, and skips every other member`() throws {
        let localized = try `WP Travel`.Localized(jsonString: Self.object)

        #expect(localized.currency == (try ISO.`4217`.Code("EUR")))
        #expect(localized.trip.pricings.map(\.id) == [4, 5].map { `WP Travel`.Pricing.ID(Cardinal(Swift.UInt($0))) })
        #expect(localized.trip.pricings.map(\.title) == ["Double &amp; breakfast", "Single"])
        let double = try #require(localized.trip.pricings.first?.categories.first)
        #expect(double.id == `WP Travel`.Pricing.Category.ID(Cardinal(10)))
        #expect(double.per == .person)
        #expect(double.regular == 1200)
        #expect(double.term == `WP Travel`.Pricing.Category.Term(title: "Adult"))
        #expect(localized.trip.pricings.last?.categories.first?.term == nil)
        #expect(double.sale)
        #expect(double.reduced == (try Decimal.Format128.text(Swift.Array("1150.50".utf8))))
        #expect(localized.trip.pricings.last?.categories.first?.per == .group)
        #expect(localized.trip.pricings.last?.categories.first?.reduced == 0)
    }

    @Test
    func `a date gives its days, the ids of its pricings and how it repeats`() throws {
        let dates = try #require(try `WP Travel`.Localized(jsonString: Self.object).trip.dates)

        #expect(dates.map(\.id) == [21, 22].map { `WP Travel`.Date.ID(Cardinal(Swift.UInt($0))) })
        #expect(dates.map(\.title) == ["Spring", "Weekly"])
        #expect(dates.first?.start == (try ISO.`8601`.`1`.CalendarDate(year: 2030, month: 4, day: 6)))
        #expect(dates.first?.end == (try ISO.`8601`.`1`.CalendarDate(year: 2030, month: 4, day: 13)))
        #expect(dates.map(\.pricings) == [[4, 5], [4]].map { $0.map { `WP Travel`.Pricing.ID(Cardinal(Swift.UInt($0))) } })
        #expect(dates.map(\.recurring) == [false, true])
        #expect(dates.map(\.years) == [.every, `WP Travel`.Date.Years(rawValue: "2030,2031")])
        #expect(dates.map(\.months) == [.every, `WP Travel`.Date.Months(rawValue: "3,4")])
    }

    @Test
    func `a localized object reads back as itself`() throws {
        let localized = try `WP Travel`.Localized(jsonString: Self.object)

        #expect(try `WP Travel`.Localized(json: localized.json) == localized)
    }
}

extension `WP Travel`.Localized.Test.`Edge Case` {
    @Test
    func `a trip without fixed departures has no dates`() throws {
        let localized = try `WP Travel`.Localized(jsonString: #"{"currency":"EUR","trip_data":{"pricings":[]}}"#)

        #expect(localized.trip.dates == nil)
        #expect(localized.trip.pricings.isEmpty)
    }

    @Test
    func `members a site leaves out read as nil, and an empty amount is no amount`() throws {
        let localized = try `WP Travel`.Localized(
            jsonString: """
                {"currency":"EUR","trip_data":{"pricings":[{"id":1,"title":"Tent",\
                "categories":[{"regular_price":"","is_sale":false,"sale_price":""}]}],\
                "dates":[{"start_date":"2030-05-01","end_date":"2030-05-03","pricing_ids":" 1 , 2,","is_recurring":false}]}}
                """
        )

        let category = try #require(localized.trip.pricings.first?.categories.first)
        #expect(category.id == nil)
        #expect(category.per == nil)
        #expect(category.regular == nil)
        #expect(category.reduced == nil)
        let date = try #require(localized.trip.dates?.first)
        #expect(date.id == nil)
        #expect(date.title == nil)
        #expect(date.years == nil)
        #expect(date.months == nil)
        #expect(date.pricings == [1, 2].map { `WP Travel`.Pricing.ID(Cardinal(Swift.UInt($0))) })
    }

    @Test
    func `an amount that is no decimal, or pricing ids that are no numbers, are refused`() {
        #expect(throws: JSON.Error.self) {
            try `WP Travel`.Localized(
                jsonString: #"{"currency":"EUR","trip_data":{"pricings":[{"id":1,"title":"Tent","categories":[{"regular_price":"ten","is_sale":false,"sale_price":""}]}]}}"#
            )
        }
        #expect(throws: JSON.Error.self) {
            try `WP Travel`.Localized(
                jsonString: #"{"currency":"EUR","trip_data":{"pricings":[],"dates":[{"start_date":"2030-05-01","end_date":"2030-05-03","pricing_ids":"one","is_recurring":false}]}}"#
            )
        }
    }
}
