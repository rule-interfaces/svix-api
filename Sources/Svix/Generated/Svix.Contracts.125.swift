public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Svix.API.Stream.Sink {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LastAckedEvent: LastAckedEvent.Interface, Sendable {
        public protocol Interface {
            func get(streamId: String, sinkId: String) async throws(Svix.Failure) -> Svix.EventOut
        }
    }
}

extension Svix.API.Stream.Sink.LastAckedEvent: HTTP.Interface {}

extension Svix.API.Stream.Sink.LastAckedEvent.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/stream"
        \.streamId
        "sink"
        \.sinkId
        "last-acked-event"
    }
}
