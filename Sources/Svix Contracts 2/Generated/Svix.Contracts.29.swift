public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Svix_Types

extension SvixContracts2.Stream.Sink {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transformation: Transformation.Interface, Sendable {
        public protocol Interface {
            func get(streamId: String, sinkId: String) async throws(Svix.Failure) -> Svix.SinkTransformationOut
            func update(streamId: String, sinkId: String, _ request: SvixContracts2.Stream.Sink.Transformation.Request.Update) async throws(Svix.Failure) -> JSON
        }
    }
}

extension SvixContracts2.Stream.Sink.Transformation: HTTP.Interface {}

extension SvixContracts2.Stream.Sink.Transformation.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/stream"
        \.streamId
        "sink"
        \.sinkId
        "transformation"
    }
}

extension SvixContracts2.Stream.Sink.Transformation.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/stream"
        \.streamId
        "sink"
        \.sinkId
        "transformation"
        HTTP.Body.json(SvixContracts2.Stream.Sink.Transformation.Request.Update.self)
    }
}

extension SvixContracts2.Stream.Sink.Transformation {
    public enum Request {}
}

extension SvixContracts2.Stream.Sink.Transformation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var code: String?

        public init(code: String? = nil) {
            self.code = code
        }
    }
}
