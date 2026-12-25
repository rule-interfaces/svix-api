public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HttpSimulateOut: Hashable, Sendable, JSON.Coded {
        public var method: String
        public var url: String
        public var headers: [String: String]
        public var body: String
        public var cancel: Bool

        public init(method: String, url: String, headers: [String: String], body: String, cancel: Bool) {
            self.method = method
            self.url = url
            self.headers = headers
            self.body = body
            self.cancel = cancel
        }
    }
}
