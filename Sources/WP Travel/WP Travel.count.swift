internal import Cardinal
internal import Coder
internal import JSON

extension `WP Travel` {
    static var count: Map<Swift.String, Cardinal?, JSON.Error>.Coder<JSON.String> {
        JSON.String().map(
            to: { (text: Swift.String) throws(JSON.Error) -> Cardinal? in
                guard !text.isEmpty else { return nil }
                guard let number = Swift.UInt(text) else { throw .typeMismatch(expected: "a count", got: "\"\(text)\"") }
                return Cardinal(number)
            },
            from: { (count: borrowing Cardinal?) throws(JSON.Error) -> Swift.String in
                count.map { "\($0)" } ?? ""
            }
        )
    }

    static var extras: Map<[Swift.String], [`WP Travel`.Extra.ID], JSON.Error>.Coder<JSON.Array<JSON.String>> {
        JSON.Array(JSON.String()).map(
            to: { (texts: [Swift.String]) throws(JSON.Error) -> [`WP Travel`.Extra.ID] in
                var ids: [`WP Travel`.Extra.ID] = []
                for text in texts {
                    guard let number = Swift.UInt(text) else { throw .typeMismatch(expected: "an extra's id", got: "\"\(text)\"") }
                    ids.append(`WP Travel`.Extra.ID(Cardinal(number)))
                }
                return ids
            },
            from: { (ids: borrowing [`WP Travel`.Extra.ID]) throws(JSON.Error) -> [Swift.String] in
                ids.map { "\($0.underlying)" }
            }
        )
    }
}
