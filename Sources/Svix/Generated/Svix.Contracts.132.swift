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

extension Svix.API.Stream {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sink: Sink.Interface, Sendable {
        public protocol Interface {
            var events: Svix.API.Stream.Sink.Events { get }
            var lastAckedEvent: Svix.API.Stream.Sink.LastAckedEvent { get }
            var nextEvent: Svix.API.Stream.Sink.NextEvent { get }
            var transformation: Svix.API.Stream.Sink.Transformation { get }
            var secret: Svix.API.Stream.Sink.Secret { get }
            var headers: Svix.API.Stream.Sink.Headers { get }
            var attempt: Svix.API.Stream.Sink.Attempt { get }
            func get(streamId: String, _ query: Svix.API.Stream.Sink.Request.GetStreamIdQueryQuery) async throws(Svix.Failure) -> Svix.ListResponseStreamSinkOut
            func create(streamId: String, _ headers: Svix.API.Stream.Sink.Request.CreateHeaders, _ request: Svix.API.Stream.Sink.Request.Create) async throws(Svix.Failure) -> Svix.StreamSinkOut
            func get(streamId: String, sinkId: String) async throws(Svix.Failure) -> Svix.StreamSinkOut
            func replace(streamId: String, sinkId: String, _ request: Svix.API.Stream.Sink.Request.Replace) async throws(Svix.Failure) -> Svix.StreamSinkOut
            func update(streamId: String, sinkId: String, _ request: Svix.API.Stream.Sink.Request.Update) async throws(Svix.Failure) -> Svix.StreamSinkOut
            func delete(streamId: String, sinkId: String) async throws(Svix.Failure)
            func sendExample(
                streamId: String,
                sinkId: String,
                _ headers: Svix.API.Stream.Sink.Request.SendExampleHeaders,
                _ request: Svix.API.Stream.Sink.Request.SendExample
            ) async throws(Svix.Failure) -> JSON
            func forceRetry(streamId: String, sinkId: String, _ headers: Svix.API.Stream.Sink.Request.ForceRetryHeaders) async throws(Svix.Failure)
            func skip(
                streamId: String,
                sinkId: String,
                _ query: Svix.API.Stream.Sink.Request.SkipQuery,
                _ headers: Svix.API.Stream.Sink.Request.SkipHeaders,
                _ request: Svix.API.Stream.Sink.Request.Skip
            ) async throws(Svix.Failure)
        }
    }
}

extension Svix.API.Stream.Sink: HTTP.Interface {}

extension Svix.API.Stream.Sink.GetStreamIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/stream"
        \.streamId
        "sink"
        HTTP.Query.form(Svix.API.Stream.Sink.Request.GetStreamIdQueryQuery.self)
    }
}

extension Svix.API.Stream.Sink.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/stream"
        \.streamId
        "sink"
        HTTP.Header.record(Svix.API.Stream.Sink.Request.CreateHeaders.self)
        HTTP.Body.json(Svix.API.Stream.Sink.Request.Create.self)
    }
}

extension Svix.API.Stream.Sink.GetStreamIdSinkId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/stream"
        \.streamId
        "sink"
        \.sinkId
    }
}

extension Svix.API.Stream.Sink.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/stream"
        \.streamId
        "sink"
        \.sinkId
        HTTP.Body.json(Svix.API.Stream.Sink.Request.Replace.self)
    }
}

extension Svix.API.Stream.Sink.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/stream"
        \.streamId
        "sink"
        \.sinkId
        HTTP.Body.json(Svix.API.Stream.Sink.Request.Update.self)
    }
}

extension Svix.API.Stream.Sink.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/stream"
        \.streamId
        "sink"
        \.sinkId
    }
}

extension Svix.API.Stream.Sink.SendExample: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/stream"
        \.streamId
        "sink"
        \.sinkId
        "send-example"
        HTTP.Header.record(Svix.API.Stream.Sink.Request.SendExampleHeaders.self)
        HTTP.Body.json(Svix.API.Stream.Sink.Request.SendExample.self)
    }
}

extension Svix.API.Stream.Sink.ForceRetry: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/stream"
        \.streamId
        "sink"
        \.sinkId
        "force-retry"
        HTTP.Header.record(Svix.API.Stream.Sink.Request.ForceRetryHeaders.self)
    }
}

extension Svix.API.Stream.Sink.Skip: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/stream"
        \.streamId
        "sink"
        \.sinkId
        "skip"
        HTTP.Query.form(Svix.API.Stream.Sink.Request.SkipQuery.self)
        HTTP.Header.record(Svix.API.Stream.Sink.Request.SkipHeaders.self)
        HTTP.Body.json(Svix.API.Stream.Sink.Request.Skip.self)
    }
}

extension Svix.API.Stream.Sink {
    public enum Request {}
}

extension Svix.API.Stream.Sink.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetStreamIdQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var iterator: String?
        public var order: Svix.API.Stream.Sink.Request.GetStreamIdQueryQuery.Order?

        public init(limit: Int64? = nil, iterator: String? = nil, order: Svix.API.Stream.Sink.Request.GetStreamIdQueryQuery.Order? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension Svix.API.Stream.Sink.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension Svix.API.Stream.Sink.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var uid: String?
        public var status: Svix.API.Stream.Sink.Request.Create.Status?
        @Named("batchSize")
        public var batchSize: Int64?
        @Named("maxWaitSecs")
        public var maxWaitSecs: Int64?
        @Named("eventTypes")
        public var eventTypes: [String]?
        public var channels: [String]?
        public var metadata: [String: String]?

        public init(
            uid: String? = nil,
            status: Svix.API.Stream.Sink.Request.Create.Status? = nil,
            batchSize: Int64? = nil,
            maxWaitSecs: Int64? = nil,
            eventTypes: [String]? = nil,
            channels: [String]? = nil,
            metadata: [String: String]? = nil
        ) {
            self.uid = uid
            self.status = status
            self.batchSize = batchSize
            self.maxWaitSecs = maxWaitSecs
            self.eventTypes = eventTypes
            self.channels = channels
            self.metadata = metadata
        }
    }
}

extension Svix.API.Stream.Sink.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var uid: String?
        public var status: Svix.API.Stream.Sink.Request.Replace.Status?
        @Named("batchSize")
        public var batchSize: Int64?
        @Named("maxWaitSecs")
        public var maxWaitSecs: Int64?
        @Named("eventTypes")
        public var eventTypes: [String]?
        public var channels: [String]?
        public var metadata: [String: String]?

        public init(
            uid: String? = nil,
            status: Svix.API.Stream.Sink.Request.Replace.Status? = nil,
            batchSize: Int64? = nil,
            maxWaitSecs: Int64? = nil,
            eventTypes: [String]? = nil,
            channels: [String]? = nil,
            metadata: [String: String]? = nil
        ) {
            self.uid = uid
            self.status = status
            self.batchSize = batchSize
            self.maxWaitSecs = maxWaitSecs
            self.eventTypes = eventTypes
            self.channels = channels
            self.metadata = metadata
        }
    }
}

extension Svix.API.Stream.Sink.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var uid: String?
        public var status: Svix.API.Stream.Sink.Request.Update.Status?
        @Named("batchSize")
        public var batchSize: Int64?
        @Named("maxWaitSecs")
        public var maxWaitSecs: Int64?
        @Named("eventTypes")
        public var eventTypes: [String]?
        public var channels: [String]?
        public var metadata: [String: String]?

        public init(
            uid: String? = nil,
            status: Svix.API.Stream.Sink.Request.Update.Status? = nil,
            batchSize: Int64? = nil,
            maxWaitSecs: Int64? = nil,
            eventTypes: [String]? = nil,
            channels: [String]? = nil,
            metadata: [String: String]? = nil
        ) {
            self.uid = uid
            self.status = status
            self.batchSize = batchSize
            self.maxWaitSecs = maxWaitSecs
            self.eventTypes = eventTypes
            self.channels = channels
            self.metadata = metadata
        }
    }
}

extension Svix.API.Stream.Sink.Request {
    public struct SendExampleHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension Svix.API.Stream.Sink.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendExample: Hashable, Sendable, JSON.Coded {
        public var events: [Svix.EventIn]

        public init(events: [Svix.EventIn]) {
            self.events = events
        }
    }
}

extension Svix.API.Stream.Sink.Request {
    public struct ForceRetryHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension Svix.API.Stream.Sink.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SkipQuery: Hashable, Sendable, Form.Coded {
        public var iterator: String?

        public init(iterator: String? = nil) {
            self.iterator = iterator
        }
    }
}

extension Svix.API.Stream.Sink.Request {
    public struct SkipHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension Svix.API.Stream.Sink.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Skip: Hashable, Sendable, JSON.Coded {
        public var iterator: String?

        public init(iterator: String? = nil) {
            self.iterator = iterator
        }
    }
}

extension Svix.API.Stream.Sink.Request.GetStreamIdQueryQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case ascending
        case descending
    }
}

extension Svix.API.Stream.Sink.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case enabled
        case disabled
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "enabled": .enabled
                case "disabled": .disabled
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .enabled: "enabled"
            case .disabled: "disabled"
            case .other(let value): value
            }
        }
    }
}

extension Svix.API.Stream.Sink.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case enabled
        case disabled
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "enabled": .enabled
                case "disabled": .disabled
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .enabled: "enabled"
            case .disabled: "disabled"
            case .other(let value): value
            }
        }
    }
}

extension Svix.API.Stream.Sink.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case enabled
        case disabled
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "enabled": .enabled
                case "disabled": .disabled
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .enabled: "enabled"
            case .disabled: "disabled"
            case .other(let value): value
            }
        }
    }
}
