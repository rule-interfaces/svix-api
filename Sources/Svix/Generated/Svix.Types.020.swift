import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OtelConfigOut: Hashable, Sendable, JSON.Coded {
        @Named("svixManaged")
        public var svixManaged: Bool
        public var url: String?
        @Named("additionalHeaders")
        public var additionalHeaders: [String: String]?

        public init(svixManaged: Bool, url: String? = nil, additionalHeaders: [String: String]? = nil) {
            self.svixManaged = svixManaged
            self.url = url
            self.additionalHeaders = additionalHeaders
        }
    }
}
