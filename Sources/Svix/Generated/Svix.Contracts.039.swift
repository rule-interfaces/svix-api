public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Svix.API.App.Endpoint.Connector {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth: Oauth.Interface, Sendable {
        public protocol Interface {
            var hubspot: Svix.API.App.Endpoint.Connector.Oauth.Hubspot { get }
        }
    }
}

extension Svix.API.App.Endpoint.Connector.Oauth: HTTP.Interface {}

extension Svix.API.App.Endpoint {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connector: Connector.Interface, Sendable {
        public protocol Interface {
            var oauth: Svix.API.App.Endpoint.Connector.Oauth { get }
            func get(appId: String, endpointId: String) async throws(Svix.Failure) -> Svix.ConnectorOut
        }
    }
}

extension Svix.API.App.Endpoint.Connector: HTTP.Interface {}

extension Svix.API.App.Endpoint.Connector.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "connector"
    }
}
