import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointOauthConfigOut: Hashable, Sendable, JSON.Coded {
        @Named("grantType")
        public var grantType: Svix.EndpointOauthConfigOut.GrantType
        @Named("authMethod")
        public var authMethod: Svix.EndpointOauthConfigOut.AuthMethod
        @Named("clientId")
        public var clientId: String
        @Named("tokenUrl")
        public var tokenUrl: String
        public var scopes: [String]?
        @Named("extraParams")
        public var extraParams: [String: String]?
        @Named("extraHeaders")
        public var extraHeaders: [String: String]?

        public init(
            grantType: Svix.EndpointOauthConfigOut.GrantType,
            authMethod: Svix.EndpointOauthConfigOut.AuthMethod,
            clientId: String,
            tokenUrl: String,
            scopes: [String]? = nil,
            extraParams: [String: String]? = nil,
            extraHeaders: [String: String]? = nil
        ) {
            self.grantType = grantType
            self.authMethod = authMethod
            self.clientId = clientId
            self.tokenUrl = tokenUrl
            self.scopes = scopes
            self.extraParams = extraParams
            self.extraHeaders = extraHeaders
        }
    }
}

extension Svix.EndpointOauthConfigOut.GrantType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "clientCredentials": .clientCredentials
            case "refreshToken": .refreshToken
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clientCredentials: "clientCredentials"
        case .refreshToken: "refreshToken"
        case .other(let value): value
        }
    }
}

extension Svix.EndpointOauthConfigOut.AuthMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "clientSecretJwt": .clientSecretJwt
            case "clientSecretBasic": .clientSecretBasic
            case "clientSecretPost": .clientSecretPost
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clientSecretJwt: "clientSecretJwt"
        case .clientSecretBasic: "clientSecretBasic"
        case .clientSecretPost: "clientSecretPost"
        case .other(let value): value
        }
    }
}

extension Svix.EndpointOauthConfigOut {
    public enum GrantType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientCredentials
        case refreshToken
        case other(String)
    }
}

extension Svix.EndpointOauthConfigOut {
    public enum AuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientSecretJwt
        case clientSecretBasic
        case clientSecretPost
        case other(String)
    }
}
