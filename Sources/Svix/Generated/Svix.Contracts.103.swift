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

extension Svix.API.EventType.Import {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Openapi: Openapi.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: Svix.API.EventType.Import.Openapi.Request.CreateHeaders,
                _ request: Svix.API.EventType.Import.Openapi.Request.Create
            ) async throws(Svix.Failure) -> Svix.EventTypeImportOpenApiOut
        }
    }
}

extension Svix.API.EventType.Import.Openapi: HTTP.Interface {}

extension Svix.API.EventType.Import.Openapi.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/event-type/import/openapi"
        HTTP.Header.record(Svix.API.EventType.Import.Openapi.Request.CreateHeaders.self)
        HTTP.Body.json(Svix.API.EventType.Import.Openapi.Request.Create.self)
    }
}

extension Svix.API.EventType.Import.Openapi {
    public enum Request {}
}

extension Svix.API.EventType.Import.Openapi.Request {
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

extension Svix.API.EventType.Import.Openapi.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("dryRun")
        public var dryRun: Bool?
        @Named("replaceAll")
        public var replaceAll: Bool?
        public var spec: JSON?
        @Named("specRaw")
        public var specRaw: String?

        public init(dryRun: Bool? = nil, replaceAll: Bool? = nil, spec: JSON? = nil, specRaw: String? = nil) {
            self.dryRun = dryRun
            self.replaceAll = replaceAll
            self.spec = spec
            self.specRaw = specRaw
        }
    }
}
