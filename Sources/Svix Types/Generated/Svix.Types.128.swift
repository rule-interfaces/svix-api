import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExportEventTypeJsonOut: Hashable, Sendable, JSON.Coded {
        @Named("openapiSchema")
        public var openapiSchema: JSON
        public var truncated: Bool

        public init(openapiSchema: JSON, truncated: Bool) {
            self.openapiSchema = openapiSchema
            self.truncated = truncated
        }
    }
}
