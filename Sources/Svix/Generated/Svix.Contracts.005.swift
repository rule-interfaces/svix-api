public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Svix.API.Auth.App.Poller {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            var rotate: Svix.API.Auth.App.Poller.Token.Rotate { get }
            func get(appId: String, endpointId: String) async throws(Svix.Failure) -> Svix.ApiTokenOut
        }
    }
}

extension Svix.API.Auth.App.Poller.Token: HTTP.Interface {}

extension Svix.API.Auth.App.Poller.Token.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/auth/app"
        \.appId
        "poller"
        \.endpointId
        "token"
    }
}

extension Svix.API.Auth.App {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Poller: Poller.Interface, Sendable {
        public protocol Interface {
            var token: Svix.API.Auth.App.Poller.Token { get }
        }
    }
}

extension Svix.API.Auth.App.Poller: HTTP.Interface {}
