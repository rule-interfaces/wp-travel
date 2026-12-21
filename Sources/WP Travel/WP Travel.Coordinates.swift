public import Cardinal
internal import Coder_Macros
internal import JSON
internal import JSON_Macros

extension `WP Travel` {
    @Coded
    @frozen public struct Coordinates: Hashable, Sendable {
        @Named("lat") public var latitude: Swift.String?
        @Named("lng") public var longitude: Swift.String?
        @Named("loc") public var location: Swift.String?
        @Named("zoomlevel") public var zoom: Cardinal?

        public init(latitude: Swift.String?, longitude: Swift.String?, location: Swift.String?, zoom: Cardinal?) {
            self.latitude = latitude
            self.longitude = longitude
            self.location = location
            self.zoom = zoom
        }
    }
}
