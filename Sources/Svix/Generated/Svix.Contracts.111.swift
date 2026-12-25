import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Svix.API.Environment {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Import: Import.Interface, Sendable {
        public protocol Interface {
            func create(_ headers: Svix.API.Environment.Import.Request.CreateHeaders, _ request: Svix.API.Environment.Import.Request.Create) async throws(Svix.Failure)
        }
    }
}

extension Svix.API.Environment.Import: HTTP.Interface {}

extension Svix.API.Environment.Import.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/environment/import"
        HTTP.Header.record(Svix.API.Environment.Import.Request.CreateHeaders.self)
        HTTP.Body.json(Svix.API.Environment.Import.Request.Create.self)
    }
}

extension Svix.API.Environment.Import {
    public enum Request {}
}

extension Svix.API.Environment.Import.Request {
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

extension Svix.API.Environment.Import.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("eventTypes")
        public var eventTypes: [Svix.EventTypeIn]?
        public var settings: JSON?
        public var connectors: [Svix.ConnectorIn]?

        public init(eventTypes: [Svix.EventTypeIn]? = nil, settings: JSON? = nil, connectors: [Svix.ConnectorIn]? = nil) {
            self.eventTypes = eventTypes
            self.settings = settings
            self.connectors = connectors
        }
    }
}
