import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Svix_Types

extension SvixContracts1.App.Endpoint.Connector.Oauth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hubspot: Hubspot.Interface, Sendable {
        public protocol Interface {
            func replace(appId: String, endpointId: String, _ request: SvixContracts1.App.Endpoint.Connector.Oauth.Hubspot.Request.Replace) async throws(Svix.Failure)
        }
    }
}

extension SvixContracts1.App.Endpoint.Connector.Oauth.Hubspot: HTTP.Interface {}

extension SvixContracts1.App.Endpoint.Connector.Oauth.Hubspot.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "connector/oauth/hubspot"
        HTTP.Body.json(SvixContracts1.App.Endpoint.Connector.Oauth.Hubspot.Request.Replace.self)
    }
}

extension SvixContracts1.App.Endpoint.Connector.Oauth.Hubspot {
    public enum Request {}
}

extension SvixContracts1.App.Endpoint.Connector.Oauth.Hubspot.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("refreshToken")
        public var refreshToken: String

        public init(refreshToken: String) {
            self.refreshToken = refreshToken
        }
    }
}
