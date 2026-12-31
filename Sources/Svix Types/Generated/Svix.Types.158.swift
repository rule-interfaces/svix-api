public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamIn: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var uid: String?
        public var metadata: [String: String]?

        public init(name: String, uid: String? = nil, metadata: [String: String]? = nil) {
            self.name = name
            self.uid = uid
            self.metadata = metadata
        }
    }
}
