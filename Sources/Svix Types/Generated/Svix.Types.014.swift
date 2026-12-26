import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListResponseApiTokenCensoredOut: Hashable, Sendable, JSON.Coded {
        public var data: [Svix.ApiTokenCensoredOut]
        public var done: Bool
        public var iterator: String?
        @Named("prevIterator")
        public var prevIterator: String?

        public init(data: [Svix.ApiTokenCensoredOut], done: Bool, iterator: String? = nil, prevIterator: String? = nil) {
            self.data = data
            self.done = done
            self.iterator = iterator
            self.prevIterator = prevIterator
        }
    }
}
