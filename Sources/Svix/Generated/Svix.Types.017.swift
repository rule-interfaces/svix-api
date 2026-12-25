import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListResponseEnvironmentModelOut: Hashable, Sendable, JSON.Coded {
        public var data: [Svix.EnvironmentModelOut]
        public var done: Bool
        public var iterator: String?
        @Named("prevIterator")
        public var prevIterator: String?

        public init(data: [Svix.EnvironmentModelOut], done: Bool, iterator: String? = nil, prevIterator: String? = nil) {
            self.data = data
            self.done = done
            self.iterator = iterator
            self.prevIterator = prevIterator
        }
    }
}
