public import Cardinal
public import Coder
public import JSON

extension `WP Travel` {
    @frozen public struct Duration: Hashable, Sendable {
        public var days: Cardinal?
        public var nights: Cardinal?

        public init(days: Cardinal?, nights: Cardinal?) {
            self.days = days
            self.nights = nights
        }
    }
}

extension `WP Travel`.Duration: JSON.Coded {
    public static var coder:
        Map<(Cardinal?, Cardinal?), Self, JSON.Error>.Coder<
            JSON.Object<
                Map<Swift.String, Cardinal?, JSON.Error>.Coder<JSON.String>,
                Map<Swift.String, Cardinal?, JSON.Error>.Coder<JSON.String>
            >
        >
    {
        let object = JSON.Object(
            JSON.Member("days", `WP Travel`.count, absent: .some(nil)),
            JSON.Member("nights", `WP Travel`.count, absent: .some(nil))
        )
        return Map.Coder(
            upstream: object,
            forward: { (fields: consuming (Cardinal?, Cardinal?)) throws(JSON.Error) in Self(days: fields.0, nights: fields.1) },
            backward: { (duration: borrowing Self) throws(JSON.Error) in (duration.days, duration.nights) }
        )
    }
}
