public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpEventsSubscribeOut: Hashable, Sendable, JSON.Coded {
        public var id: String
        @Named("endpointId")
        public var endpointId: String
        public var truncated: Bool
        @Named("refreshBefore")
        public var refreshBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var cursor: String?

        public init(id: String, endpointId: String, truncated: Bool, refreshBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, cursor: String? = nil) {
            self.id = id
            self.endpointId = endpointId
            self.truncated = truncated
            self.refreshBefore = refreshBefore
            self.cursor = cursor
        }
    }
}
