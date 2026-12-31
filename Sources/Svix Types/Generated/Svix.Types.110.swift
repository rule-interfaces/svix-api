import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BigQueryConfigPatch: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String?
        @Named("datasetId")
        public var datasetId: String?
        @Named("tableId")
        public var tableId: String?
        public var credentials: String?

        public init(projectId: String? = nil, datasetId: String? = nil, tableId: String? = nil, credentials: String? = nil) {
            self.projectId = projectId
            self.datasetId = datasetId
            self.tableId = tableId
            self.credentials = credentials
        }
    }
}
