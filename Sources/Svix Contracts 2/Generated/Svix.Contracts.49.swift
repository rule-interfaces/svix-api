public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON
public import Svix_Types

extension SvixContracts2.Connector {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Options: Options.Interface, Sendable {
        public protocol Interface {
            func get(connectorId: String) async throws(Svix.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Svix.ConnectorOptions?>
            func replace(connectorId: String, _ request: Svix.ConnectorOptions) async throws(Svix.Failure) -> Svix.ConnectorOptions
        }
    }
}

extension SvixContracts2.Connector.Options: HTTP.Interface {}

extension SvixContracts2.Connector.Options.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/connector"
        \.connectorId
        "options"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<Svix.ConnectorOptions.Codec>>>, Svix.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(Svix.ConnectorOptions.coder))), or: Svix.Failure.refusal)
    }
}

extension SvixContracts2.Connector.Options.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/connector"
        \.connectorId
        "options"
        HTTP.Body.json(Svix.ConnectorOptions.self)
    }
}
