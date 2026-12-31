public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointTransformationOut: Hashable, Sendable, JSON.Coded {
        public var code: String?
        public var enabled: Bool?
        public var variables: [String: String]?
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(code: String? = nil, enabled: Bool? = nil, variables: [String: String]? = nil, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.code = code
            self.enabled = enabled
            self.variables = variables
            self.updatedAt = updatedAt
        }
    }
}
