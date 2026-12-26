public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Svix_Types

extension SvixContracts2.Stream.Sink {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LastAckedEvent: LastAckedEvent.Interface, Sendable {
        public protocol Interface {
            func get(streamId: String, sinkId: String) async throws(Svix.Failure) -> Svix.EventOut
        }
    }
}

extension SvixContracts2.Stream.Sink.LastAckedEvent: HTTP.Interface {}

extension SvixContracts2.Stream.Sink.LastAckedEvent.Get: HTTP.Operation {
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
