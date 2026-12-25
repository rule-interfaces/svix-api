public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IngestLogOut: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var sourceId: String
        public var statusCode: Int64
        public var errorText: String
        public var headers: [String: String]
        public var payload: String
        public var createdAt: String
        public var updatedAt: String

        public init(id: String, sourceId: String, statusCode: Int64, errorText: String, headers: [String: String], payload: String, createdAt: String, updatedAt: String) {
            self.id = id
            self.sourceId = sourceId
            self.statusCode = statusCode
            self.errorText = errorText
            self.headers = headers
            self.payload = payload
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
