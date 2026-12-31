public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Svix_Types

extension SvixContracts1.App.Destination {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Headers: Headers.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, destinationId: String) async throws(Svix.Failure) -> Svix.EndpointHeadersOut
            func update(appId: String, destinationId: String, _ request: SvixContracts1.App.Destination.Headers.Request.Update) async throws(Svix.Failure) -> Svix.EndpointHeadersOut
        }
    }
}

extension SvixContracts1.App.Destination.Headers: HTTP.Interface {}

extension SvixContracts1.App.Destination.Headers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "destination"
        \.destinationId
        "headers"
    }
}

extension SvixContracts1.App.Destination.Headers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/app"
        \.appId
        "destination"
        \.destinationId
        "headers"
        HTTP.Body.json(SvixContracts1.App.Destination.Headers.Request.Update.self)
    }
}

extension SvixContracts1.App.Destination.Headers {
    public enum Request {}
}

extension SvixContracts1.App.Destination.Headers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var headers: [String: String?]

        public init(headers: [String: String?]) {
            self.headers = headers
        }
    }
}
