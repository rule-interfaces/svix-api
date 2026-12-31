import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListResponseIngestEndpointOut: Hashable, Sendable, JSON.Coded {
        public var data: [Svix.IngestEndpointOut]
        public var done: Bool
        public var iterator: String?
        @Named("prevIterator")
        public var prevIterator: String?

        public init(data: [Svix.IngestEndpointOut], done: Bool, iterator: String? = nil, prevIterator: String? = nil) {
            self.data = data
            self.done = done
            self.iterator = iterator
            self.prevIterator = prevIterator
        }
    }
}
