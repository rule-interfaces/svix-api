public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339
public import Svix_Types

extension SvixContracts2.Stream.Sink {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attempt: Attempt.Interface, Sendable {
        public protocol Interface {
            func get(streamId: String, sinkId: String, _ query: SvixContracts2.Stream.Sink.Attempt.Request.GetStreamIdSinkIdQuery) async throws(Svix.Failure) -> Svix.ListResponseSinkAttemptOut
            func get(streamId: String, sinkId: String, attemptId: String) async throws(Svix.Failure) -> Svix.SinkAttemptOut
        }
    }
}

extension SvixContracts2.Stream.Sink.Attempt: HTTP.Interface {}

extension SvixContracts2.Stream.Sink.Attempt.GetStreamIdSinkIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/stream"
        \.streamId
        "sink"
        \.sinkId
        "attempt"
        HTTP.Query.form(SvixContracts2.Stream.Sink.Attempt.Request.GetStreamIdSinkIdQuery.self)
    }
}

extension SvixContracts2.Stream.Sink.Attempt.GetStreamIdSinkIdAttemptId: HTTP.Operation {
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

extension SvixContracts2.Stream.Sink.Attempt {
    public enum Request {}
}

extension SvixContracts2.Stream.Sink.Attempt.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetStreamIdSinkIdQuery: Hashable, Sendable, Form.Coded {
        public var limit: UInt64?
        public var iterator: String?
        public var status: Int64?
        public var before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var withContent: Bool?

        public init(
            limit: UInt64? = nil,
            iterator: String? = nil,
            status: Int64? = nil,
            before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            withContent: Bool? = nil
        ) {
            self.limit = limit
            self.iterator = iterator
            self.status = status
            self.before = before
            self.after = after
            self.withContent = withContent
        }
    }
}
