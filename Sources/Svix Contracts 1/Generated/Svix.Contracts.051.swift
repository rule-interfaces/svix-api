public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Svix_Types

extension SvixContracts1.App.Endpoint {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth: Oauth.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, endpointId: String) async throws(Svix.Failure) -> Svix.EndpointOauthOut
            func replace(appId: String, endpointId: String, _ request: SvixContracts1.App.Endpoint.Oauth.Request.Replace) async throws(Svix.Failure)
            func delete(appId: String, endpointId: String) async throws(Svix.Failure)
        }
    }
}

extension SvixContracts1.App.Endpoint.Oauth: HTTP.Interface {}

extension SvixContracts1.App.Endpoint.Oauth.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "oauth"
    }
}

extension SvixContracts1.App.Endpoint.Oauth.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "oauth"
        HTTP.Body.json(SvixContracts1.App.Endpoint.Oauth.Request.Replace.self)
    }
}

extension SvixContracts1.App.Endpoint.Oauth.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "oauth"
    }
}

extension SvixContracts1.App.Endpoint.Oauth {
    public enum Request {}
}

extension SvixContracts1.App.Endpoint.Oauth.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("grantType")
        public var grantType: SvixContracts1.App.Endpoint.Oauth.Request.Replace.GrantType
        @Named("authMethod")
        public var authMethod: SvixContracts1.App.Endpoint.Oauth.Request.Replace.AuthMethod
        @Named("clientId")
        public var clientId: String
        @Named("tokenUrl")
        public var tokenUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("jwtParams")
        public var jwtParams: Svix.ClientSecretJwtParamsIn?
        @Named("clientSecret")
        public var clientSecret: String?
        public var scopes: [String]?
        @Named("extraParams")
        public var extraParams: [String: String]?
        @Named("refreshToken")
        public var refreshToken: String?
        @Named("extraHeaders")
        public var extraHeaders: [String: String]?

        public init(
            grantType: SvixContracts1.App.Endpoint.Oauth.Request.Replace.GrantType,
            authMethod: SvixContracts1.App.Endpoint.Oauth.Request.Replace.AuthMethod,
            clientId: String,
            tokenUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            jwtParams: Svix.ClientSecretJwtParamsIn? = nil,
            clientSecret: String? = nil,
            scopes: [String]? = nil,
            extraParams: [String: String]? = nil,
            refreshToken: String? = nil,
            extraHeaders: [String: String]? = nil
        ) {
            self.grantType = grantType
            self.authMethod = authMethod
            self.clientId = clientId
            self.tokenUrl = tokenUrl
            self.jwtParams = jwtParams
            self.clientSecret = clientSecret
            self.scopes = scopes
            self.extraParams = extraParams
            self.refreshToken = refreshToken
            self.extraHeaders = extraHeaders
        }
    }
}

extension SvixContracts1.App.Endpoint.Oauth.Request.Replace.GrantType {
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

extension SvixContracts1.App.Endpoint.Oauth.Request.Replace.AuthMethod {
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

extension SvixContracts1.App.Endpoint.Oauth.Request.Replace {
    public enum GrantType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientCredentials
        case refreshToken
        case other(String)
    }
}

extension SvixContracts1.App.Endpoint.Oauth.Request.Replace {
    public enum AuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientSecretJwt
        case clientSecretBasic
        case clientSecretPost
        case other(String)
    }
}
