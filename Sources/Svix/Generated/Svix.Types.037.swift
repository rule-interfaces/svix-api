import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientSecretJwtParamsIn: Hashable, Sendable, JSON.Coded {
        @Named("secretBase64")
        public var secretBase64: String
        @Named("signingAlgorithm")
        public var signingAlgorithm: String
        @Named("secretId")
        public var secretId: String?
        @Named("tokenExpirySecs")
        public var tokenExpirySecs: Int64?

        public init(secretBase64: String, signingAlgorithm: String, secretId: String? = nil, tokenExpirySecs: Int64? = nil) {
            self.secretBase64 = secretBase64
            self.signingAlgorithm = signingAlgorithm
            self.secretId = secretId
            self.tokenExpirySecs = tokenExpirySecs
        }
    }
}
