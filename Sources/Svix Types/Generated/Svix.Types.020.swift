import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OtelConfigIn: Hashable, Sendable, JSON.Coded {
        public var url: String
        @Named("additionalHeaders")
        public var additionalHeaders: [String: String]?

        public init(url: String, additionalHeaders: [String: String]? = nil) {
            self.url = url
            self.additionalHeaders = additionalHeaders
        }
    }
}
