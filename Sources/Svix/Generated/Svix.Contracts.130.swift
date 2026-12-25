public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Svix.API.Stream.Sink {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Headers: Headers.Interface, Sendable {
        public protocol Interface {
            func get(streamId: String, sinkId: String) async throws(Svix.Failure) -> Svix.EndpointHeadersOut
            func update(streamId: String, sinkId: String, _ request: Svix.API.Stream.Sink.Headers.Request.Update) async throws(Svix.Failure) -> Svix.EndpointHeadersOut
        }
    }
}

extension Svix.API.Stream.Sink.Headers: HTTP.Interface {}

extension Svix.API.Stream.Sink.Headers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/stream"
        \.streamId
        "sink"
        \.sinkId
        "headers"
    }
}

extension Svix.API.Stream.Sink.Headers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/stream"
        \.streamId
        "sink"
        \.sinkId
        "headers"
        HTTP.Body.json(Svix.API.Stream.Sink.Headers.Request.Update.self)
    }
}

extension Svix.API.Stream.Sink.Headers {
    public enum Request {}
}

extension Svix.API.Stream.Sink.Headers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var headers: [String: String]

        public init(headers: [String: String]) {
            self.headers = headers
        }
    }
}
