public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestEndpointTransformationOut: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var enabled: Bool?
        public var variables: [String: String]?

        public init(code: String? = nil, enabled: Bool? = nil, variables: [String: String]? = nil) {
            self.code = code
            self.enabled = enabled
            self.variables = variables
        }
    }
}
