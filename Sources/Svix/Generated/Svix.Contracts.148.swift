public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Svix.API.Connector {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Options: Options.Interface, Sendable {
        public protocol Interface {
            func get(connectorId: String) async throws(Svix.Failure) -> Svix.ConnectorOptions
            func replace(connectorId: String, _ request: Svix.ConnectorOptions) async throws(Svix.Failure) -> Svix.ConnectorOptions
        }
    }
}

extension Svix.API.Connector.Options: HTTP.Interface {}

extension Svix.API.Connector.Options.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/connector"
        \.connectorId
        "options"
    }
}

extension Svix.API.Connector.Options.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/connector"
        \.connectorId
        "options"
        HTTP.Body.json(Svix.ConnectorOptions.self)
    }
}
