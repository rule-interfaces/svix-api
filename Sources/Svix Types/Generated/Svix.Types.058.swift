import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpEventsPollOut: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var events: [Svix.McpEventOccurrenceOut]
        public var cursor: String
        public var truncated: Bool
        @Named("hasMore")
        public var hasMore: Bool
        @Named("nextPollMs")
        public var nextPollMs: UInt64

        public init(id: String, events: [Svix.McpEventOccurrenceOut], cursor: String, truncated: Bool, hasMore: Bool, nextPollMs: UInt64) {
            self.id = id
            self.events = events
            self.cursor = cursor
            self.truncated = truncated
            self.hasMore = hasMore
            self.nextPollMs = nextPollMs
        }
    }
}
