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

extension Svix.API.Stream.PollingEndpoint {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Consumer: Consumer.Interface, Sendable {
        public protocol Interface {
            func get(streamId: String, sinkId: String, consumerId: String, _ query: Svix.API.Stream.PollingEndpoint.Consumer.Request.GetQuery) async throws(Svix.Failure) -> Svix.StreamPollerV2PollOut
            func commit(
                streamId: String,
                sinkId: String,
                consumerId: String,
                _ headers: Svix.API.Stream.PollingEndpoint.Consumer.Request.CommitHeaders,
                _ request: Svix.API.Stream.PollingEndpoint.Consumer.Request.Commit
            ) async throws(Svix.Failure)
        }
    }
}

extension Svix.API.Stream.PollingEndpoint.Consumer: HTTP.Interface {}

extension Svix.API.Stream.PollingEndpoint.Consumer.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/stream"
        \.streamId
        "polling-endpoint"
        \.sinkId
        "consumer"
        \.consumerId
        HTTP.Query.form(Svix.API.Stream.PollingEndpoint.Consumer.Request.GetQuery.self)
    }
}

extension Svix.API.Stream.PollingEndpoint.Consumer.Commit: HTTP.Acknowledged {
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
        HTTP.Header.record(Svix.API.Stream.PollingEndpoint.Consumer.Request.CommitHeaders.self)
        HTTP.Body.json(Svix.API.Stream.PollingEndpoint.Consumer.Request.Commit.self)
    }
}

extension Svix.API.Stream.PollingEndpoint.Consumer {
    public enum Request {}
}

extension Svix.API.Stream.PollingEndpoint.Consumer.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var leaseDurationMs: Int64?
        public var startingPosition: Svix.API.Stream.PollingEndpoint.Consumer.Request.GetQuery.StartingPosition?

        public init(limit: Int64? = nil, leaseDurationMs: Int64? = nil, startingPosition: Svix.API.Stream.PollingEndpoint.Consumer.Request.GetQuery.StartingPosition? = nil) {
            self.limit = limit
            self.leaseDurationMs = leaseDurationMs
            self.startingPosition = startingPosition
        }
    }
}

extension Svix.API.Stream.PollingEndpoint.Consumer.Request {
    public struct CommitHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }

        public static var names: [String] { ["idempotency-key"] }
        public static var lists: [String] { [] }
        public static var prefixes: [String] { [] }

        public init(values: Values, prefixed: [String: [String: String]]) {
            self.init(idempotencyKey: values.idempotencyKey)
        }

        public var values: Values { .init(idempotencyKey: idempotencyKey) }

        public var prefixed: [String: [String: String]] { [:] }

        @Form(keys: .snake, arrays: .repeated)
        public struct Values: Hashable, Sendable, Form.Coded {
            @Named("idempotency-key")
            public var idempotencyKey: String?

            public init(idempotencyKey: String? = nil) {
                self.idempotencyKey = idempotencyKey
            }
        }
    }
}

extension Svix.API.Stream.PollingEndpoint.Consumer.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Commit: Hashable, Sendable, JSON.Coded {
        public var offset: Int64

        public init(offset: Int64) {
            self.offset = offset
        }
    }
}

extension Svix.API.Stream.PollingEndpoint.Consumer.Request.GetQuery {
    public enum StartingPosition: String, Hashable, Sendable, Form.Coded {
        case earliest
        case latest
    }
}
