import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientSecretJwtParamsIn: Hashable, Sendable, JSON.Coded {
        @Named("secretBase64")
        public var secretBase64: String
        @Named("signingAlgorithm")
        public let signingAlgorithm: Svix.ClientSecretJwtParamsIn.SigningAlgorithm
        @Named("secretId")
        public var secretId: String?
        @Named("tokenExpirySecs")
        public var tokenExpirySecs: UInt64?

        public init(secretBase64: String, secretId: String? = nil, tokenExpirySecs: UInt64? = nil) {
            self.secretBase64 = secretBase64
            self.secretId = secretId
            self.tokenExpirySecs = tokenExpirySecs
            self.signingAlgorithm = .rs256
        }

        private init(secretBase64: String, signingAlgorithm: Svix.ClientSecretJwtParamsIn.SigningAlgorithm, secretId: String?, tokenExpirySecs: UInt64?) {
            self.secretBase64 = secretBase64
            self.signingAlgorithm = signingAlgorithm
            self.secretId = secretId
            self.tokenExpirySecs = tokenExpirySecs
        }
    }
}

extension Svix.ClientSecretJwtParamsIn.SigningAlgorithm {
    public var description: String { rawValue }
}

extension Svix.ClientSecretJwtParamsIn {
    public enum SigningAlgorithm: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rs256 = "RS256"
    }
}
