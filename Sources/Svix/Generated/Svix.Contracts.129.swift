public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Svix.API.Stream.Sink {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secret: Secret.Interface, Sendable {
        public protocol Interface {
            var rotate: Svix.API.Stream.Sink.Secret.Rotate { get }
            func get(streamId: String, sinkId: String) async throws(Svix.Failure) -> Svix.SinkSecretOut
        }
    }
}

extension Svix.API.Stream.Sink.Secret: HTTP.Interface {}

extension Svix.API.Stream.Sink.Secret.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/stream"
        \.streamId
        "sink"
        \.sinkId
        "secret"
    }
}
