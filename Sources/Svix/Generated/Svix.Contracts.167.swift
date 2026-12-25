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

extension Svix.API.Ingest {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Source: Source.Interface, Sendable {
        public protocol Interface {
            var token: Svix.API.Ingest.Source.Token { get }
            var log: Svix.API.Ingest.Source.Log { get }
            var endpoint: Svix.API.Ingest.Source.Endpoint { get }
            func get(_ query: Svix.API.Ingest.Source.Request.GetQueryQuery) async throws(Svix.Failure) -> Svix.ListResponseIngestSourceOut
            func create(_ headers: Svix.API.Ingest.Source.Request.CreateHeaders, _ request: Svix.API.Ingest.Source.Request.Create) async throws(Svix.Failure) -> Svix.IngestSourceOut
            func get(sourceId: String) async throws(Svix.Failure) -> Svix.IngestSourceOut
            func replace(sourceId: String, _ request: Svix.API.Ingest.Source.Request.Replace) async throws(Svix.Failure) -> Svix.IngestSourceOut
            func update(sourceId: String, _ request: Svix.API.Ingest.Source.Request.Update) async throws(Svix.Failure) -> Svix.IngestSourceOut
            func delete(sourceId: String) async throws(Svix.Failure)
            func dashboard(
                sourceId: String,
                _ headers: Svix.API.Ingest.Source.Request.DashboardHeaders,
                _ request: Svix.API.Ingest.Source.Request.Dashboard
            ) async throws(Svix.Failure) -> Svix.AppPortalAccessOut
        }
    }
}

extension Svix.API.Ingest.Source: HTTP.Interface {}

extension Svix.API.Ingest.Source.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ingest/api/v1/source"
        HTTP.Query.form(Svix.API.Ingest.Source.Request.GetQueryQuery.self)
    }
}

extension Svix.API.Ingest.Source.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "ingest/api/v1/source"
        HTTP.Header.record(Svix.API.Ingest.Source.Request.CreateHeaders.self)
        HTTP.Body.json(Svix.API.Ingest.Source.Request.Create.self)
    }
}

extension Svix.API.Ingest.Source.GetSourceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "ingest/api/v1/source"
        \.sourceId
    }
}

extension Svix.API.Ingest.Source.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "ingest/api/v1/source"
        \.sourceId
        HTTP.Body.json(Svix.API.Ingest.Source.Request.Replace.self)
    }
}

extension Svix.API.Ingest.Source.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "ingest/api/v1/source"
        \.sourceId
        HTTP.Body.json(Svix.API.Ingest.Source.Request.Update.self)
    }
}

extension Svix.API.Ingest.Source.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "ingest/api/v1/source"
        \.sourceId
    }
}

extension Svix.API.Ingest.Source.Dashboard: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "ingest/api/v1/source"
        \.sourceId
        "dashboard"
        HTTP.Header.record(Svix.API.Ingest.Source.Request.DashboardHeaders.self)
        HTTP.Body.json(Svix.API.Ingest.Source.Request.Dashboard.self)
    }
}

extension Svix.API.Ingest.Source {
    public enum Request {}
}

extension Svix.API.Ingest.Source.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var iterator: String?
        public var order: Svix.API.Ingest.Source.Request.GetQueryQuery.Order?

        public init(limit: Int64? = nil, iterator: String? = nil, order: Svix.API.Ingest.Source.Request.GetQueryQuery.Order? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension Svix.API.Ingest.Source.Request {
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

extension Svix.API.Ingest.Source.Request {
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

extension Svix.API.Ingest.Source.Request {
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

extension Svix.API.Ingest.Source.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var uid: String?
        public var metadata: [String: String]?

        public init(name: String? = nil, uid: String? = nil, metadata: [String: String]? = nil) {
            self.name = name
            self.uid = uid
            self.metadata = metadata
        }
    }
}

extension Svix.API.Ingest.Source.Request {
    public struct DashboardHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension Svix.API.Ingest.Source.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dashboard: Hashable, Sendable, JSON.Coded {
        public var expiry: Int64?
        @Named("readOnly")
        public var readOnly: Bool?

        public init(expiry: Int64? = nil, readOnly: Bool? = nil) {
            self.expiry = expiry
            self.readOnly = readOnly
        }
    }
}

extension Svix.API.Ingest.Source.Request.GetQueryQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case ascending
        case descending
    }
}
