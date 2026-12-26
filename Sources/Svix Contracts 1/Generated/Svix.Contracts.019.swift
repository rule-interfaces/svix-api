public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Svix_Types

extension SvixContracts1.Auth.Stream.Sink.Poller {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            var rotate: SvixContracts1.Auth.Stream.Sink.Poller.Token.Rotate { get }
            func get(streamId: String, sinkId: String) async throws(Svix.Failure) -> Svix.ApiTokenOut
        }
    }
}

extension SvixContracts1.Auth.Stream.Sink.Poller.Token: HTTP.Interface {}

extension SvixContracts1.Auth.Stream.Sink.Poller.Token.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/auth/stream"
        \.streamId
        "sink"
        \.sinkId
        "poller/token"
    }
}
