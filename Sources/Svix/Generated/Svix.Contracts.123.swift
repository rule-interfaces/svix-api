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
    public struct EventType: EventType.Interface, Sendable {
        public protocol Interface {
            func get(_ query: Svix.API.Stream.EventType.Request.GetQueryQuery) async throws(Svix.Failure) -> Svix.ListResponseStreamEventTypeOut
            func create(_ headers: Svix.API.Stream.EventType.Request.CreateHeaders, _ request: Svix.API.Stream.EventType.Request.Create) async throws(Svix.Failure) -> Svix.StreamEventTypeOut
            func get(name: String) async throws(Svix.Failure) -> Svix.StreamEventTypeOut
            func replace(name: String, _ request: Svix.API.Stream.EventType.Request.Replace) async throws(Svix.Failure) -> Svix.StreamEventTypeOut
            func update(name: String, _ request: Svix.API.Stream.EventType.Request.Update) async throws(Svix.Failure) -> Svix.StreamEventTypeOut
            func delete(name: String, _ query: Svix.API.Stream.EventType.Request.DeleteQuery) async throws(Svix.Failure)
        }
    }
}

extension Svix.API.Stream.EventType: HTTP.Interface {}

extension Svix.API.Stream.EventType.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/stream/event-type"
        HTTP.Query.form(Svix.API.Stream.EventType.Request.GetQueryQuery.self)
    }
}

extension Svix.API.Stream.EventType.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/stream/event-type"
        HTTP.Header.record(Svix.API.Stream.EventType.Request.CreateHeaders.self)
        HTTP.Body.json(Svix.API.Stream.EventType.Request.Create.self)
    }
}

extension Svix.API.Stream.EventType.GetName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/stream/event-type"
        \.name
    }
}

extension Svix.API.Stream.EventType.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/stream/event-type"
        \.name
        HTTP.Body.json(Svix.API.Stream.EventType.Request.Replace.self)
    }
}

extension Svix.API.Stream.EventType.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/stream/event-type"
        \.name
        HTTP.Body.json(Svix.API.Stream.EventType.Request.Update.self)
    }
}

extension Svix.API.Stream.EventType.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/stream/event-type"
        \.name
        HTTP.Query.form(Svix.API.Stream.EventType.Request.DeleteQuery.self)
    }
}

extension Svix.API.Stream.EventType {
    public enum Request {}
}

extension Svix.API.Stream.EventType.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var iterator: String?
        public var order: Svix.API.Stream.EventType.Request.GetQueryQuery.Order?
        public var includeArchived: Bool?
        public var archiveStatus: Svix.API.Stream.EventType.Request.GetQueryQuery.ArchiveStatus?

        public init(
            limit: Int64? = nil,
            iterator: String? = nil,
            order: Svix.API.Stream.EventType.Request.GetQueryQuery.Order? = nil,
            includeArchived: Bool? = nil,
            archiveStatus: Svix.API.Stream.EventType.Request.GetQueryQuery.ArchiveStatus? = nil
        ) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
            self.includeArchived = includeArchived
            self.archiveStatus = archiveStatus
        }
    }
}

extension Svix.API.Stream.EventType.Request {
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

extension Svix.API.Stream.EventType.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        @Named("featureFlags")
        public var featureFlags: [String]?
        public var deprecated: Bool?
        public var archived: Bool?

        public init(name: String, description: String? = nil, featureFlags: [String]? = nil, deprecated: Bool? = nil, archived: Bool? = nil) {
            self.name = name
            self.description = description
            self.featureFlags = featureFlags
            self.deprecated = deprecated
            self.archived = archived
        }
    }
}

extension Svix.API.Stream.EventType.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        @Named("featureFlags")
        public var featureFlags: [String]?
        public var deprecated: Bool?
        public var archived: Bool?

        public init(name: String, description: String? = nil, featureFlags: [String]? = nil, deprecated: Bool? = nil, archived: Bool? = nil) {
            self.name = name
            self.description = description
            self.featureFlags = featureFlags
            self.deprecated = deprecated
            self.archived = archived
        }
    }
}

extension Svix.API.Stream.EventType.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("featureFlags")
        public var featureFlags: [String]?
        public var deprecated: Bool?
        public var archived: Bool?

        public init(description: String? = nil, featureFlags: [String]? = nil, deprecated: Bool? = nil, archived: Bool? = nil) {
            self.description = description
            self.featureFlags = featureFlags
            self.deprecated = deprecated
            self.archived = archived
        }
    }
}

extension Svix.API.Stream.EventType.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var expunge: Bool?

        public init(expunge: Bool? = nil) {
            self.expunge = expunge
        }
    }
}

extension Svix.API.Stream.EventType.Request.GetQueryQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case ascending
        case descending
    }
}

extension Svix.API.Stream.EventType.Request.GetQueryQuery {
    public enum ArchiveStatus: String, Hashable, Sendable, Form.Coded {
        case active
        case archived
        case all
    }
}
