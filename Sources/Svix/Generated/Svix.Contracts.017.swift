public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Svix.API.Auth.Stream.Sink.Poller {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            var rotate: Svix.API.Auth.Stream.Sink.Poller.Token.Rotate { get }
            func get(streamId: String, sinkId: String) async throws(Svix.Failure) -> Svix.ApiTokenOut
        }
    }
}

extension Svix.API.Auth.Stream.Sink.Poller.Token: HTTP.Interface {}

extension Svix.API.Auth.Stream.Sink.Poller.Token.Get: HTTP.Operation {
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

extension Svix.API.Auth.Stream.Sink {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Poller: Poller.Interface, Sendable {
        public protocol Interface {
            var token: Svix.API.Auth.Stream.Sink.Poller.Token { get }
        }
    }
}

extension Svix.API.Auth.Stream.Sink.Poller: HTTP.Interface {}
