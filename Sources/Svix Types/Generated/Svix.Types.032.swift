public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointSecretOut: Hashable, Sendable, JSON.Coded {
        public var key: String

        public init(key: String) {
            self.key = key
        }
    }
}

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointHeadersOut: Hashable, Sendable, JSON.Coded {
        public var headers: [String: String]
        public var sensitive: [String]

        public init(headers: [String: String], sensitive: [String]) {
            self.headers = headers
            self.sensitive = sensitive
        }
    }
}
