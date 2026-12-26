import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Svix_Types

extension SvixContracts2.Stream.PollingEndpoint {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Consumer: Consumer.Interface, Sendable {
        public protocol Interface {
            func get(
                streamId: String,
                sinkId: String,
                consumerId: String,
                _ query: SvixContracts2.Stream.PollingEndpoint.Consumer.Request.GetQuery
            ) async throws(Svix.Failure) -> Svix.StreamPollerV2PollOut
            func commit(
                streamId: String,
                sinkId: String,
                consumerId: String,
                _ headers: SvixContracts2.Stream.PollingEndpoint.Consumer.Request.CommitHeaders,
                _ request: SvixContracts2.Stream.PollingEndpoint.Consumer.Request.Commit
            ) async throws(Svix.Failure)
        }
    }
}

extension SvixContracts2.Stream.PollingEndpoint.Consumer: HTTP.Interface {}

extension SvixContracts2.Stream.PollingEndpoint.Consumer.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/stream"
        \.streamId
        "polling-endpoint"
        \.sinkId
        "consumer"
        \.consumerId
        HTTP.Query.form(SvixContracts2.Stream.PollingEndpoint.Consumer.Request.GetQuery.self)
    }
}

extension SvixContracts2.Stream.PollingEndpoint.Consumer.Commit: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/stream"
        \.streamId
        "polling-endpoint"
        \.sinkId
        "consumer"
        \.consumerId
        "commit"
        HTTP.Header.record(SvixContracts2.Stream.PollingEndpoint.Consumer.Request.CommitHeaders.self)
        HTTP.Body.json(SvixContracts2.Stream.PollingEndpoint.Consumer.Request.Commit.self)
    }
}

extension SvixContracts2.Stream.PollingEndpoint.Consumer {
    public enum Request {}
}

extension SvixContracts2.Stream.PollingEndpoint.Consumer.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: UInt64?
        public var leaseDurationMs: UInt64?
        public var startingPosition: SvixContracts2.Stream.PollingEndpoint.Consumer.Request.GetQuery.StartingPosition?

        public init(limit: UInt64? = nil, leaseDurationMs: UInt64? = nil, startingPosition: SvixContracts2.Stream.PollingEndpoint.Consumer.Request.GetQuery.StartingPosition? = nil) {
            self.limit = limit
            self.leaseDurationMs = leaseDurationMs
            self.startingPosition = startingPosition
        }
    }
}

extension SvixContracts2.Stream.PollingEndpoint.Consumer.Request {
    public struct CommitHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts2.Stream.PollingEndpoint.Consumer.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Commit: Hashable, Sendable, JSON.Coded {
        public var offset: UInt64

        public init(offset: UInt64) {
            self.offset = offset
        }
    }
}

extension SvixContracts2.Stream.PollingEndpoint.Consumer.Request.GetQuery.StartingPosition {
    public var description: String { rawValue }
}

extension SvixContracts2.Stream.PollingEndpoint.Consumer.Request.GetQuery {
    public enum StartingPosition: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case earliest
        case latest
    }
}

extension SvixContracts2.Stream.PollingEndpoint.Consumer.Request.CommitHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts2.Stream.PollingEndpoint.Consumer.Request.CommitHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
