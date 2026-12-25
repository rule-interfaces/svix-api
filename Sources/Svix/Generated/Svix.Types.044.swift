import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoConfigV1Out: Hashable, Sendable, JSON.Coded {
        @Named("updatedAt")
        public var updatedAt: String
        public var token: String
        @Named("endpId")
        public var endpId: String

        public init(updatedAt: String, token: String, endpId: String) {
            self.updatedAt = updatedAt
            self.token = token
            self.endpId = endpId
        }
    }
}
