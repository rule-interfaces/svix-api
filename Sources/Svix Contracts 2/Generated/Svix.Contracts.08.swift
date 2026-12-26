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
    public struct EventType: EventType.Interface, Sendable {
        public protocol Interface {
            var list: SvixContracts2.EventType.List { get }
            var `import`: SvixContracts2.EventType.Import { get }
            var retrySchedule: SvixContracts2.EventType.RetrySchedule { get }
            var export: SvixContracts2.EventType.Export { get }
            func get(_ query: SvixContracts2.EventType.Request.GetQuery) async throws(Svix.Failure) -> Svix.ListResponseEventTypeOut
            func create(_ headers: SvixContracts2.EventType.Request.CreateHeaders, _ request: SvixContracts2.EventType.Request.Create) async throws(Svix.Failure) -> Svix.EventTypeOut
            func get(eventTypeName: String) async throws(Svix.Failure) -> Svix.EventTypeOut
            func replace(eventTypeName: String, _ request: SvixContracts2.EventType.Request.Replace) async throws(Svix.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Svix.EventTypeOut>
            func update(eventTypeName: String, _ request: SvixContracts2.EventType.Request.Update) async throws(Svix.Failure) -> Svix.EventTypeOut
            func delete(eventTypeName: String, _ query: SvixContracts2.EventType.Request.DeleteQuery) async throws(Svix.Failure)
        }
    }
}

extension SvixContracts2.EventType: HTTP.Interface {}

extension SvixContracts2.EventType.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/event-type"
        HTTP.Query.form(SvixContracts2.EventType.Request.GetQuery.self)
    }
}

extension SvixContracts2.EventType.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/event-type"
        HTTP.Header.record(SvixContracts2.EventType.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts2.EventType.Request.Create.self)
    }
}

extension SvixContracts2.EventType.GetEventTypeName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/event-type"
        \.eventTypeName
    }
}

extension SvixContracts2.EventType.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/event-type"
        \.eventTypeName
        HTTP.Body.json(SvixContracts2.EventType.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Svix.EventTypeOut.Codec>>, Svix.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Svix.EventTypeOut.coder)), or: Svix.Failure.refusal)
    }
}

extension SvixContracts2.EventType.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/event-type"
        \.eventTypeName
        HTTP.Body.json(SvixContracts2.EventType.Request.Update.self)
    }
}

extension SvixContracts2.EventType.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/event-type"
        \.eventTypeName
        HTTP.Query.form(SvixContracts2.EventType.Request.DeleteQuery.self)
    }
}

extension SvixContracts2.EventType {
    public enum Request {}
}

extension SvixContracts2.EventType.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: UInt64?
        public var iterator: String?
        public var order: SvixContracts2.EventType.Request.GetQuery.Order?
        public var includeArchived: Bool?
        public var archiveStatus: SvixContracts2.EventType.Request.GetQuery.ArchiveStatus?
        public var withContent: Bool?

        public init(
            limit: UInt64? = nil,
            iterator: String? = nil,
            order: SvixContracts2.EventType.Request.GetQuery.Order? = nil,
            includeArchived: Bool? = nil,
            archiveStatus: SvixContracts2.EventType.Request.GetQuery.ArchiveStatus? = nil,
            withContent: Bool? = nil
        ) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
            self.includeArchived = includeArchived
            self.archiveStatus = archiveStatus
            self.withContent = withContent
        }
    }
}

extension SvixContracts2.EventType.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts2.EventType.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String
        @Named("descriptionTranslations")
        public var descriptionTranslations: [String: String]?
        public var archived: Bool?
        public var deprecated: Bool?
        public var schemas: JSON?
        @Named("groupName")
        public var groupName: String?
        @Named("featureFlags")
        public var featureFlags: [String]?
        @Named("featureFlagsQuery")
        public var featureFlagsQuery: String?

        public init(
            name: String,
            description: String,
            descriptionTranslations: [String: String]? = nil,
            archived: Bool? = nil,
            deprecated: Bool? = nil,
            schemas: JSON? = nil,
            groupName: String? = nil,
            featureFlags: [String]? = nil,
            featureFlagsQuery: String? = nil
        ) {
            self.name = name
            self.description = description
            self.descriptionTranslations = descriptionTranslations
            self.archived = archived
            self.deprecated = deprecated
            self.schemas = schemas
            self.groupName = groupName
            self.featureFlags = featureFlags
            self.featureFlagsQuery = featureFlagsQuery
        }
    }
}

extension SvixContracts2.EventType.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var description: String
        @Named("descriptionTranslations")
        public var descriptionTranslations: [String: String]?
        public var archived: Bool?
        public var deprecated: Bool?
        public var schemas: JSON?
        @Named("featureFlags")
        public var featureFlags: [String]?
        @Named("featureFlagsQuery")
        public var featureFlagsQuery: String?
        @Named("groupName")
        public var groupName: String?

        public init(
            description: String,
            descriptionTranslations: [String: String]? = nil,
            archived: Bool? = nil,
            deprecated: Bool? = nil,
            schemas: JSON? = nil,
            featureFlags: [String]? = nil,
            featureFlagsQuery: String? = nil,
            groupName: String? = nil
        ) {
            self.description = description
            self.descriptionTranslations = descriptionTranslations
            self.archived = archived
            self.deprecated = deprecated
            self.schemas = schemas
            self.featureFlags = featureFlags
            self.featureFlagsQuery = featureFlagsQuery
            self.groupName = groupName
        }
    }
}

extension SvixContracts2.EventType.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("descriptionTranslations")
        public var descriptionTranslations: [String: String]?
        public var archived: Bool?
        public var deprecated: Bool?
        public var schemas: JSON?
        @Named("featureFlags")
        public var featureFlags: [String]?
        @Named("featureFlagsQuery")
        public var featureFlagsQuery: String?
        @Named("groupName")
        public var groupName: String?

        public init(
            description: String? = nil,
            descriptionTranslations: [String: String]? = nil,
            archived: Bool? = nil,
            deprecated: Bool? = nil,
            schemas: JSON? = nil,
            featureFlags: [String]? = nil,
            featureFlagsQuery: String? = nil,
            groupName: String? = nil
        ) {
            self.description = description
            self.descriptionTranslations = descriptionTranslations
            self.archived = archived
            self.deprecated = deprecated
            self.schemas = schemas
            self.featureFlags = featureFlags
            self.featureFlagsQuery = featureFlagsQuery
            self.groupName = groupName
        }
    }
}

extension SvixContracts2.EventType.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var expunge: Bool?

        public init(expunge: Bool? = nil) {
            self.expunge = expunge
        }
    }
}

extension SvixContracts2.EventType.Request.GetQuery.Order {
    public var description: String { rawValue }
}

extension SvixContracts2.EventType.Request.GetQuery.ArchiveStatus {
    public var description: String { rawValue }
}

extension SvixContracts2.EventType.Request.GetQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ascending
        case descending
    }
}

extension SvixContracts2.EventType.Request.GetQuery {
    public enum ArchiveStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case archived
        case all
    }
}

extension SvixContracts2.EventType.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts2.EventType.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
