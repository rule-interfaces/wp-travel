internal import Coder
internal import Decimal
internal import JSON

extension `WP Travel` {
    static var amount: Map<Swift.String, Decimal.Format128?, JSON.Error>.Coder<JSON.String> {
        JSON.String().map(
            to: { (text: Swift.String) throws(JSON.Error) -> Decimal.Format128? in
                guard !text.isEmpty else { return nil }
                do throws(Decimal.Error) {
                    return try Decimal.Format128.text(Swift.Array(text.utf8))
                } catch {
                    throw .typeMismatch(expected: "decimal amount", got: "\"\(text)\" (\(error))")
                }
            },
            from: { (amount: borrowing Decimal.Format128?) throws(JSON.Error) -> Swift.String in
                guard let amount = copy amount else { return "" }
                var bytes: [Swift.UInt8] = []
                amount.text.render(appending: &bytes, notation: .plain)
                return Swift.String(decoding: bytes, as: Swift.UTF8.self)
            }
        )
    }
}
