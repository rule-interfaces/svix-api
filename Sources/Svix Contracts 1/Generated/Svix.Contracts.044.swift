public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON
public import Svix_Types

extension SvixContracts1.App.Endpoint {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connector: Connector.Interface, Sendable {
        public protocol Interface {
            var oauth: SvixContracts1.App.Endpoint.Connector.Oauth { get }
            func get(appId: String, endpointId: String) async throws(Svix.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Svix.ConnectorOut?>
        }
    }
}

extension SvixContracts1.App.Endpoint.Connector: HTTP.Interface {}

extension SvixContracts1.App.Endpoint.Connector.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "connector"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.JSON<Svix.ConnectorOut.Codec>>>, Svix.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.JSON(Svix.ConnectorOut.coder))), or: Svix.Failure.refusal)
    }
}
