public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension Svix.API.Stream.Sink {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attempt: Attempt.Interface, Sendable {
        public protocol Interface {
            func get(streamId: String, sinkId: String, _ query: Svix.API.Stream.Sink.Attempt.Request.GetStreamIdSinkIdQueryQuery) async throws(Svix.Failure) -> Svix.ListResponseSinkAttemptOut
            func get(streamId: String, sinkId: String, attemptId: String) async throws(Svix.Failure) -> Svix.SinkAttemptOut
        }
    }
}

extension Svix.API.Stream.Sink.Attempt: HTTP.Interface {}

extension Svix.API.Stream.Sink.Attempt.GetStreamIdSinkIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/stream"
        \.streamId
        "sink"
        \.sinkId
        "attempt"
        HTTP.Query.form(Svix.API.Stream.Sink.Attempt.Request.GetStreamIdSinkIdQueryQuery.self)
    }
}

extension Svix.API.Stream.Sink.Attempt.GetStreamIdSinkIdAttemptId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/stream"
        \.streamId
        "sink"
        \.sinkId
        "attempt"
        \.attemptId
    }
}

extension Svix.API.Stream.Sink.Attempt {
    public enum Request {}
}

extension Svix.API.Stream.Sink.Attempt.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetStreamIdSinkIdQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var iterator: String?
        public var status: Int64?
        public var before: String?
        public var after: String?
        public var withContent: Bool?

        public init(limit: Int64? = nil, iterator: String? = nil, status: Int64? = nil, before: String? = nil, after: String? = nil, withContent: Bool? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.status = status
            self.before = before
            self.after = after
            self.withContent = withContent
        }
    }
}
