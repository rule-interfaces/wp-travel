internal import Coder_Macros
internal import JSON
internal import JSON_Macros

extension `WP Travel` {
    @Coded
    @frozen public struct Tab: Hashable, Sendable {
        @Named("tab_key") public var key: Swift.String
        public var label: Swift.String
        @Named("show_in_menu") public var shown: Swift.Bool

        public init(key: Swift.String, label: Swift.String, shown: Swift.Bool) {
            self.key = key
            self.label = label
            self.shown = shown
        }
    }
}
