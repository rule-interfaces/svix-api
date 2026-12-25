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
    public struct EventType: EventType.Interface, Sendable {
        public protocol Interface {
            var list: Svix.API.EventType.List { get }
            var `import`: Svix.API.EventType.Import { get }
            var retrySchedule: Svix.API.EventType.RetrySchedule { get }
            var export: Svix.API.EventType.Export { get }
            func get(_ query: Svix.API.EventType.Request.GetQueryQuery) async throws(Svix.Failure) -> Svix.ListResponseEventTypeOut
            func create(_ headers: Svix.API.EventType.Request.CreateHeaders, _ request: Svix.API.EventType.Request.Create) async throws(Svix.Failure) -> Svix.EventTypeOut
            func get(eventTypeName: String) async throws(Svix.Failure) -> Svix.EventTypeOut
            func replace(eventTypeName: String, _ request: Svix.API.EventType.Request.Replace) async throws(Svix.Failure) -> Svix.EventTypeOut
            func update(eventTypeName: String, _ request: Svix.API.EventType.Request.Update) async throws(Svix.Failure) -> Svix.EventTypeOut
            func delete(eventTypeName: String, _ query: Svix.API.EventType.Request.DeleteQuery) async throws(Svix.Failure)
        }
    }
}

extension Svix.API.EventType: HTTP.Interface {}

extension Svix.API.EventType.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/event-type"
        HTTP.Query.form(Svix.API.EventType.Request.GetQueryQuery.self)
    }
}

extension Svix.API.EventType.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/event-type"
        HTTP.Header.record(Svix.API.EventType.Request.CreateHeaders.self)
        HTTP.Body.json(Svix.API.EventType.Request.Create.self)
    }
}

extension Svix.API.EventType.GetEventTypeName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/event-type"
        \.eventTypeName
    }
}

extension Svix.API.EventType.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/event-type"
        \.eventTypeName
        HTTP.Body.json(Svix.API.EventType.Request.Replace.self)
    }
}

extension Svix.API.EventType.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/event-type"
        \.eventTypeName
        HTTP.Body.json(Svix.API.EventType.Request.Update.self)
    }
}

extension Svix.API.EventType.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/event-type"
        \.eventTypeName
        HTTP.Query.form(Svix.API.EventType.Request.DeleteQuery.self)
    }
}

extension Svix.API.EventType {
    public enum Request {}
}

extension Svix.API.EventType.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var iterator: String?
        public var order: Svix.API.EventType.Request.GetQueryQuery.Order?
        public var includeArchived: Bool?
        public var archiveStatus: Svix.API.EventType.Request.GetQueryQuery.ArchiveStatus?
        public var withContent: Bool?

        public init(
            limit: Int64? = nil,
            iterator: String? = nil,
            order: Svix.API.EventType.Request.GetQueryQuery.Order? = nil,
            includeArchived: Bool? = nil,
            archiveStatus: Svix.API.EventType.Request.GetQueryQuery.ArchiveStatus? = nil,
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

extension Svix.API.EventType.Request {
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

extension Svix.API.EventType.Request {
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

extension Svix.API.EventType.Request {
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

extension Svix.API.EventType.Request {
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

extension Svix.API.EventType.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var expunge: Bool?

        public init(expunge: Bool? = nil) {
            self.expunge = expunge
        }
    }
}

extension Svix.API.EventType.Request.GetQueryQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case ascending
        case descending
    }
}

extension Svix.API.EventType.Request.GetQueryQuery {
    public enum ArchiveStatus: String, Hashable, Sendable, Form.Coded {
        case active
        case archived
        case all
    }
}
