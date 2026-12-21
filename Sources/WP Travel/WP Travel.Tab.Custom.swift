internal import Coder_Macros
internal import JSON
internal import JSON_Macros

extension `WP Travel`.Tab {
    @Coded
    @frozen public struct Custom: Hashable, Sendable {
        @Named("tab_key") public var key: Swift.String
        public var label: Swift.String
        public var content: Swift.String
        @Named("show_in_menu") public var shown: `WP Travel`.Choice

        public init(key: Swift.String, label: Swift.String, content: Swift.String, shown: `WP Travel`.Choice) {
            self.key = key
            self.label = label
            self.content = content
            self.shown = shown
        }
    }
}
