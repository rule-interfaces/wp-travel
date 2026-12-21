internal import Coder_Macros
internal import JSON
internal import JSON_Macros

extension `WP Travel` {
    @Coded
    @frozen public struct Question: Hashable, Sendable {
        public var question: Swift.String
        public var answer: Swift.String

        public init(question: Swift.String, answer: Swift.String) {
            self.question = question
            self.answer = answer
        }
    }
}
