import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageAttemptHeadersOut: Hashable, Sendable, JSON.Coded {
        @Named("sentHeaders")
        public var sentHeaders: [String: String]
        public var sensitive: [String]
        @Named("responseHeaders")
        public var responseHeaders: [[String]]?

        public init(sentHeaders: [String: String], sensitive: [String], responseHeaders: [[String]]? = nil) {
            self.sentHeaders = sentHeaders
            self.sensitive = sensitive
            self.responseHeaders = responseHeaders
        }
    }
}
