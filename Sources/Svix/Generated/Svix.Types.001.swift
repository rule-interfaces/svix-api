import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationIn: Hashable, Sendable, JSON.Coded {
        public var name: String
        @Named("throttleRate")
        public var throttleRate: Int64?
        public var uid: String?
        public var metadata: [String: String]?

        public init(name: String, throttleRate: Int64? = nil, uid: String? = nil, metadata: [String: String]? = nil) {
            self.name = name
            self.throttleRate = throttleRate
            self.uid = uid
            self.metadata = metadata
        }
    }
}
