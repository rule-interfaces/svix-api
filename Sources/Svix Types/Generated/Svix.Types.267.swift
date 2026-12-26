import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OtelSpanSimulateOut: Hashable, Sendable, JSON.Coded {
        public var attributes: [String: Svix.OtelAttributeSimulateOut]
        public var kind: String?
        @Named("traceIdKey")
        public var traceIdKey: String?
        @Named("spanIdKey")
        public var spanIdKey: String?
        @Named("parentSpanIdKey")
        public var parentSpanIdKey: String?
        @Named("startTime")
        public var startTime: String?
        @Named("endTime")
        public var endTime: String?
        public var name: String?

        public init(
            attributes: [String: Svix.OtelAttributeSimulateOut],
            kind: String? = nil,
            traceIdKey: String? = nil,
            spanIdKey: String? = nil,
            parentSpanIdKey: String? = nil,
            startTime: String? = nil,
            endTime: String? = nil,
            name: String? = nil
        ) {
            self.attributes = attributes
            self.kind = kind
            self.traceIdKey = traceIdKey
            self.spanIdKey = spanIdKey
            self.parentSpanIdKey = parentSpanIdKey
            self.startTime = startTime
            self.endTime = endTime
            self.name = name
        }
    }
}
