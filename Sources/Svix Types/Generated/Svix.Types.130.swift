public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventTypeImportOpenApiOut: Hashable, Sendable, JSON.Coded {
        public var data: Svix.EventTypeImportOpenApiOutData

        public init(data: Svix.EventTypeImportOpenApiOutData) {
            self.data = data
        }
    }
}
