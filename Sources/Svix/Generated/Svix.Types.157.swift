public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventTypeImportOpenApiOutData: Hashable, Sendable, JSON.Coded {
        public var modified: [String]
        public var toModify: [Svix.EventTypeFromOpenApi]?

        public init(modified: [String], toModify: [Svix.EventTypeFromOpenApi]? = nil) {
            self.modified = modified
            self.toModify = toModify
        }
    }
}
