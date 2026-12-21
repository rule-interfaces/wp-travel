internal import Coder_Macros
internal import JSON
internal import JSON_Macros

extension `WP Travel` {
    @Coded
    @frozen public struct Utilities: Hashable, Sendable {
        @Named("wp_travel_itinerary_custom_tab_cnt_") public var tabs: [`WP Travel`.Tab.Custom]?

        public init(tabs: [`WP Travel`.Tab.Custom]?) {
            self.tabs = tabs
        }
    }
}
