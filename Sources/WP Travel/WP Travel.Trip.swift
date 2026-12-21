public import Cardinal
internal import Coder_Macros
internal import JSON
internal import JSON_Macros

extension `WP Travel` {
    @Coded(nulls: .omitted)
    @frozen public struct Trip: Hashable, Sendable {
        public var pricings: [`WP Travel`.Pricing]
        public var dates: [`WP Travel`.Date]?
        @Named("trip_code") public var code: Swift.String?
        @Named("trip_duration") public var duration: `WP Travel`.Duration?
        @Named("enable_sale") public var sale: Swift.Bool?
        @Named("group_size") public var group: Cardinal?
        @Named("trip_overview") public var overview: Swift.String?
        @Named("trip_include") public var includes: Swift.String?
        @Named("trip_exclude") public var excludes: Swift.String?
        @Named("trip_outline") public var outline: Swift.String?
        @Named("faqs") public var questions: [`WP Travel`.Question]?
        @Named("trip_tabs") public var tabs: [`WP Travel`.Tab]?
        public var utilities: `WP Travel`.Utilities?
        @Named("map_data") public var map: `WP Travel`.Coordinates?

        public init(
            pricings: [`WP Travel`.Pricing],
            dates: [`WP Travel`.Date]?,
            code: Swift.String? = nil,
            duration: `WP Travel`.Duration? = nil,
            sale: Swift.Bool? = nil,
            group: Cardinal? = nil,
            overview: Swift.String? = nil,
            includes: Swift.String? = nil,
            excludes: Swift.String? = nil,
            outline: Swift.String? = nil,
            questions: [`WP Travel`.Question]? = nil,
            tabs: [`WP Travel`.Tab]? = nil,
            utilities: `WP Travel`.Utilities? = nil,
            map: `WP Travel`.Coordinates? = nil
        ) {
            self.pricings = pricings
            self.dates = dates
            self.code = code
            self.duration = duration
            self.sale = sale
            self.group = group
            self.overview = overview
            self.includes = includes
            self.excludes = excludes
            self.outline = outline
            self.questions = questions
            self.tabs = tabs
            self.utilities = utilities
            self.map = map
        }
    }
}
