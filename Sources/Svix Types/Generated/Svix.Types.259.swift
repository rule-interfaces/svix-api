public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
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
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: String,
            sourceId: String,
            statusCode: Int64,
            errorText: String,
            headers: [String: String],
            payload: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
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
