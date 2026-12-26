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

extension SvixContracts1.Management {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomDomain: CustomDomain.Interface, Sendable {
        public protocol Interface {
            func get(_ query: SvixContracts1.Management.CustomDomain.Request.GetQuery) async throws(Svix.Failure) -> Svix.ListResponseCustomDomainOut
            func create(
                _ headers: SvixContracts1.Management.CustomDomain.Request.CreateHeaders,
                _ request: SvixContracts1.Management.CustomDomain.Request.Create
            ) async throws(Svix.Failure) -> Svix.CustomDomainOut
            func get(customDomainId: String) async throws(Svix.Failure) -> Svix.CustomDomainOut
            func delete(customDomainId: String) async throws(Svix.Failure)
            func disable(customDomainId: String, _ headers: SvixContracts1.Management.CustomDomain.Request.DisableHeaders) async throws(Svix.Failure) -> Svix.CustomDomainOut
            func enable(customDomainId: String, _ headers: SvixContracts1.Management.CustomDomain.Request.EnableHeaders) async throws(Svix.Failure) -> Svix.CustomDomainOut
        }
    }
}

extension SvixContracts1.Management.CustomDomain: HTTP.Interface {}

extension SvixContracts1.Management.CustomDomain.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/management/custom-domain"
        HTTP.Query.form(SvixContracts1.Management.CustomDomain.Request.GetQuery.self)
    }
}

extension SvixContracts1.Management.CustomDomain.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/management/custom-domain"
        HTTP.Header.record(SvixContracts1.Management.CustomDomain.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts1.Management.CustomDomain.Request.Create.self)
    }
}

extension SvixContracts1.Management.CustomDomain.GetCustomDomainId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/management/custom-domain"
        \.customDomainId
    }
}

extension SvixContracts1.Management.CustomDomain.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/management/custom-domain"
        \.customDomainId
    }
}

extension SvixContracts1.Management.CustomDomain.Disable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/management/custom-domain"
        \.customDomainId
        "disable"
        HTTP.Header.record(SvixContracts1.Management.CustomDomain.Request.DisableHeaders.self)
    }
}

extension SvixContracts1.Management.CustomDomain.Enable: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/management/custom-domain"
        \.customDomainId
        "enable"
        HTTP.Header.record(SvixContracts1.Management.CustomDomain.Request.EnableHeaders.self)
    }
}

extension SvixContracts1.Management.CustomDomain {
    public enum Request {}
}

extension SvixContracts1.Management.CustomDomain.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: UInt64?
        public var iterator: String?
        public var order: SvixContracts1.Management.CustomDomain.Request.GetQuery.Order?

        public init(limit: UInt64? = nil, iterator: String? = nil, order: SvixContracts1.Management.CustomDomain.Request.GetQuery.Order? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension SvixContracts1.Management.CustomDomain.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.Management.CustomDomain.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var type: SvixContracts1.Management.CustomDomain.Request.Create.TypeValue
        public var region: SvixContracts1.Management.CustomDomain.Request.Create.Region?

        public init(domain: String, type: SvixContracts1.Management.CustomDomain.Request.Create.TypeValue, region: SvixContracts1.Management.CustomDomain.Request.Create.Region? = nil) {
            self.domain = domain
            self.type = type
            self.region = region
        }
    }
}

extension SvixContracts1.Management.CustomDomain.Request {
    public struct DisableHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.Management.CustomDomain.Request {
    public struct EnableHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.Management.CustomDomain.Request.GetQuery.Order {
    public var description: String { rawValue }
}

extension SvixContracts1.Management.CustomDomain.Request.GetQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ascending
        case descending
    }
}

extension SvixContracts1.Management.CustomDomain.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.Management.CustomDomain.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.Management.CustomDomain.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "app-portal": .appPortal
            case "event-catalog": .eventCatalog
            case "ingest": .ingest
            case "mcp": .mcp
            case "polling-endpoint": .pollingEndpoint
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .appPortal: "app-portal"
        case .eventCatalog: "event-catalog"
        case .ingest: "ingest"
        case .mcp: "mcp"
        case .pollingEndpoint: "polling-endpoint"
        case .other(let value): value
        }
    }
}

extension SvixContracts1.Management.CustomDomain.Request.Create.Region {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "us": .us
            case "eu": .eu
            case "au": .au
            case "ca": .ca
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .us: "us"
        case .eu: "eu"
        case .au: "au"
        case .ca: "ca"
        case .other(let value): value
        }
    }
}

extension SvixContracts1.Management.CustomDomain.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appPortal
        case eventCatalog
        case ingest
        case mcp
        case pollingEndpoint
        case other(String)
    }
}

extension SvixContracts1.Management.CustomDomain.Request.Create {
    public enum Region: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case us
        case eu
        case au
        case ca
        case other(String)
    }
}

extension SvixContracts1.Management.CustomDomain.Request.DisableHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.Management.CustomDomain.Request.DisableHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.Management.CustomDomain.Request.EnableHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.Management.CustomDomain.Request.EnableHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
