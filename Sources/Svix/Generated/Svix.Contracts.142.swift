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

extension Svix.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stream: Stream.Interface, Sendable {
        public protocol Interface {
            var eventType: Svix.API.Stream.EventType { get }
            var sink: Svix.API.Stream.Sink { get }
            var events: Svix.API.Stream.Events { get }
            var pollingEndpoint: Svix.API.Stream.PollingEndpoint { get }
            var transformations: Svix.API.Stream.Transformations { get }
            var alertEmail: Svix.API.Stream.AlertEmail { get }
            func get(_ query: Svix.API.Stream.Request.GetQueryQuery) async throws(Svix.Failure) -> Svix.ListResponseStreamOut
            func create(_ headers: Svix.API.Stream.Request.CreateHeaders, _ request: Svix.API.Stream.Request.Create) async throws(Svix.Failure) -> Svix.StreamOut
            func get(streamId: String) async throws(Svix.Failure) -> Svix.StreamOut
            func replace(streamId: String, _ request: Svix.API.Stream.Request.Replace) async throws(Svix.Failure) -> Svix.StreamOut
            func update(streamId: String, _ request: Svix.API.Stream.Request.Update) async throws(Svix.Failure) -> Svix.StreamOut
            func delete(streamId: String) async throws(Svix.Failure)
        }
    }
}

extension Svix.API.Stream: HTTP.Interface {}

extension Svix.API.Stream.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/stream"
        HTTP.Query.form(Svix.API.Stream.Request.GetQueryQuery.self)
    }
}

extension Svix.API.Stream.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/stream"
        HTTP.Header.record(Svix.API.Stream.Request.CreateHeaders.self)
        HTTP.Body.json(Svix.API.Stream.Request.Create.self)
    }
}

extension Svix.API.Stream.GetStreamId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/stream"
        \.streamId
    }
}

extension Svix.API.Stream.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/stream"
        \.streamId
        HTTP.Body.json(Svix.API.Stream.Request.Replace.self)
    }
}

extension Svix.API.Stream.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/stream"
        \.streamId
        HTTP.Body.json(Svix.API.Stream.Request.Update.self)
    }
}

extension Svix.API.Stream.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/stream"
        \.streamId
    }
}

extension Svix.API.Stream {
    public enum Request {}
}

extension Svix.API.Stream.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var iterator: String?
        public var order: Svix.API.Stream.Request.GetQueryQuery.Order?

        public init(limit: Int64? = nil, iterator: String? = nil, order: Svix.API.Stream.Request.GetQueryQuery.Order? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension Svix.API.Stream.Request {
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

extension Svix.API.Stream.Request {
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

extension Svix.API.Stream.Request {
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

extension Svix.API.Stream.Request {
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

extension Svix.API.Stream.Request.GetQueryQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case ascending
        case descending
    }
}
