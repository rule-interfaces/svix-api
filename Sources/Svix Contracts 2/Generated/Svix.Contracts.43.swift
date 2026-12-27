import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Svix_Types

extension SvixContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stream: Stream.Interface, Sendable {
        public protocol Interface {
            var eventType: SvixContracts2.Stream.EventType { get }
            var sink: SvixContracts2.Stream.Sink { get }
            var events: SvixContracts2.Stream.Events { get }
            var pollingEndpoint: SvixContracts2.Stream.PollingEndpoint { get }
            var transformations: SvixContracts2.Stream.Transformations { get }
            var alertEmail: SvixContracts2.Stream.AlertEmail { get }
            func get(_ query: SvixContracts2.Stream.Request.GetQuery) async throws(Svix.Failure) -> Svix.ListResponseStreamOut
            func create(_ headers: SvixContracts2.Stream.Request.CreateHeaders, _ request: SvixContracts2.Stream.Request.Create) async throws(Svix.Failure) -> Svix.StreamOut
            func get(streamId: String) async throws(Svix.Failure) -> Svix.StreamOut
            func replace(streamId: String, _ request: SvixContracts2.Stream.Request.Replace) async throws(Svix.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Svix.StreamOut>
            func update(streamId: String, _ request: SvixContracts2.Stream.Request.Update) async throws(Svix.Failure) -> Svix.StreamOut
            func delete(streamId: String) async throws(Svix.Failure)
        }
    }
}

extension SvixContracts2.Stream: HTTP.Interface {}

extension SvixContracts2.Stream.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/stream"
        HTTP.Query.form(SvixContracts2.Stream.Request.GetQuery.self)
    }
}

extension SvixContracts2.Stream.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/stream"
        HTTP.Header.record(SvixContracts2.Stream.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts2.Stream.Request.Create.self)
    }
}

extension SvixContracts2.Stream.GetStreamId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/stream/event-type")
        "api/v1/stream"
        \.streamId
    }
}

extension SvixContracts2.Stream.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/stream"
        \.streamId
        HTTP.Body.json(SvixContracts2.Stream.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Svix.StreamOut.Codec>>, Svix.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Svix.StreamOut.coder)), or: Svix.Failure.refusal)
    }
}

extension SvixContracts2.Stream.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/stream"
        \.streamId
        HTTP.Body.json(SvixContracts2.Stream.Request.Update.self)
    }
}

extension SvixContracts2.Stream.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/stream"
        \.streamId
    }
}

extension SvixContracts2.Stream {
    public enum Request {}
}

extension SvixContracts2.Stream.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: UInt64?
        public var iterator: String?
        public var order: SvixContracts2.Stream.Request.GetQuery.Order?

        public init(limit: UInt64? = nil, iterator: String? = nil, order: SvixContracts2.Stream.Request.GetQuery.Order? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension SvixContracts2.Stream.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts2.Stream.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var uid: String?
        public var metadata: [String: String]?

        public init(name: String, uid: String? = nil, metadata: [String: String]? = nil) {
            self.name = name
            self.uid = uid
            self.metadata = metadata
        }
    }
}

extension SvixContracts2.Stream.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var uid: String?
        public var metadata: [String: String]?

        public init(name: String, uid: String? = nil, metadata: [String: String]? = nil) {
            self.name = name
            self.uid = uid
            self.metadata = metadata
        }
    }
}

extension SvixContracts2.Stream.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var uid: String?
        public var metadata: [String: String]?

        public init(description: String? = nil, uid: String? = nil, metadata: [String: String]? = nil) {
            self.description = description
            self.uid = uid
            self.metadata = metadata
        }
    }
}

extension SvixContracts2.Stream.Request.GetQuery.Order {
    public var description: String { rawValue }
}

extension SvixContracts2.Stream.Request.GetQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ascending
        case descending
    }
}

extension SvixContracts2.Stream.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts2.Stream.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
