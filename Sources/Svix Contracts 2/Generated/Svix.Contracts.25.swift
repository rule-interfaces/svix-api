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

extension SvixContracts2.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EventType: EventType.Interface, Sendable {
        public protocol Interface {
            func get(_ query: SvixContracts2.Stream.EventType.Request.GetQuery) async throws(Svix.Failure) -> Svix.ListResponseStreamEventTypeOut
            func create(
                _ headers: SvixContracts2.Stream.EventType.Request.CreateHeaders,
                _ request: SvixContracts2.Stream.EventType.Request.Create
            ) async throws(Svix.Failure) -> Svix.StreamEventTypeOut
            func get(name: String) async throws(Svix.Failure) -> Svix.StreamEventTypeOut
            func replace(name: String, _ request: SvixContracts2.Stream.EventType.Request.Replace) async throws(Svix.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Svix.StreamEventTypeOut>
            func update(name: String, _ request: SvixContracts2.Stream.EventType.Request.Update) async throws(Svix.Failure) -> Svix.StreamEventTypeOut
            func delete(name: String, _ query: SvixContracts2.Stream.EventType.Request.DeleteQuery) async throws(Svix.Failure)
        }
    }
}

extension SvixContracts2.Stream.EventType: HTTP.Interface {}

extension SvixContracts2.Stream.EventType.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/stream/event-type"
        HTTP.Query.form(SvixContracts2.Stream.EventType.Request.GetQuery.self)
    }
}

extension SvixContracts2.Stream.EventType.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/stream/event-type"
        HTTP.Header.record(SvixContracts2.Stream.EventType.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts2.Stream.EventType.Request.Create.self)
    }
}

extension SvixContracts2.Stream.EventType.GetName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/stream/event-type"
        \.name
    }
}

extension SvixContracts2.Stream.EventType.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/stream/event-type"
        \.name
        HTTP.Body.json(SvixContracts2.Stream.EventType.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Svix.StreamEventTypeOut.Codec>>, Svix.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Svix.StreamEventTypeOut.coder)), or: Svix.Failure.refusal)
    }
}

extension SvixContracts2.Stream.EventType.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/stream/event-type"
        \.name
        HTTP.Body.json(SvixContracts2.Stream.EventType.Request.Update.self)
    }
}

extension SvixContracts2.Stream.EventType.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/stream/event-type"
        \.name
        HTTP.Query.form(SvixContracts2.Stream.EventType.Request.DeleteQuery.self)
    }
}

extension SvixContracts2.Stream.EventType {
    public enum Request {}
}

extension SvixContracts2.Stream.EventType.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: UInt64?
        public var iterator: String?
        public var order: SvixContracts2.Stream.EventType.Request.GetQuery.Order?
        public var includeArchived: Bool?
        public var archiveStatus: SvixContracts2.Stream.EventType.Request.GetQuery.ArchiveStatus?

        public init(
            limit: UInt64? = nil,
            iterator: String? = nil,
            order: SvixContracts2.Stream.EventType.Request.GetQuery.Order? = nil,
            includeArchived: Bool? = nil,
            archiveStatus: SvixContracts2.Stream.EventType.Request.GetQuery.ArchiveStatus? = nil
        ) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
            self.includeArchived = includeArchived
            self.archiveStatus = archiveStatus
        }
    }
}

extension SvixContracts2.Stream.EventType.Request {
    public struct CreateHeaders: Hashable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts2.Stream.EventType.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        @Named("featureFlags")
        public var featureFlags: [String]?
        @Named("featureFlagsQuery")
        public var featureFlagsQuery: String?
        public var deprecated: Bool?
        public var archived: Bool?

        public init(name: String, description: String? = nil, featureFlags: [String]? = nil, featureFlagsQuery: String? = nil, deprecated: Bool? = nil, archived: Bool? = nil) {
            self.name = name
            self.description = description
            self.featureFlags = featureFlags
            self.featureFlagsQuery = featureFlagsQuery
            self.deprecated = deprecated
            self.archived = archived
        }
    }
}

extension SvixContracts2.Stream.EventType.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        @Named("featureFlags")
        public var featureFlags: [String]?
        @Named("featureFlagsQuery")
        public var featureFlagsQuery: String?
        public var deprecated: Bool?
        public var archived: Bool?

        public init(name: String, description: String? = nil, featureFlags: [String]? = nil, featureFlagsQuery: String? = nil, deprecated: Bool? = nil, archived: Bool? = nil) {
            self.name = name
            self.description = description
            self.featureFlags = featureFlags
            self.featureFlagsQuery = featureFlagsQuery
            self.deprecated = deprecated
            self.archived = archived
        }
    }
}

extension SvixContracts2.Stream.EventType.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("featureFlags")
        public var featureFlags: [String]?
        @Named("featureFlagsQuery")
        public var featureFlagsQuery: String?
        public var deprecated: Bool?
        public var archived: Bool?

        public init(description: String? = nil, featureFlags: [String]? = nil, featureFlagsQuery: String? = nil, deprecated: Bool? = nil, archived: Bool? = nil) {
            self.description = description
            self.featureFlags = featureFlags
            self.featureFlagsQuery = featureFlagsQuery
            self.deprecated = deprecated
            self.archived = archived
        }
    }
}

extension SvixContracts2.Stream.EventType.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var expunge: Bool?

        public init(expunge: Bool? = nil) {
            self.expunge = expunge
        }
    }
}

extension SvixContracts2.Stream.EventType.Request.GetQuery.Order {
    public var description: String { rawValue }
}

extension SvixContracts2.Stream.EventType.Request.GetQuery.ArchiveStatus {
    public var description: String { rawValue }
}

extension SvixContracts2.Stream.EventType.Request.GetQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ascending
        case descending
    }
}

extension SvixContracts2.Stream.EventType.Request.GetQuery {
    public enum ArchiveStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
        case all
    }
}

extension SvixContracts2.Stream.EventType.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts2.Stream.EventType.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
