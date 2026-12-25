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

extension Svix.API.App.Msg {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkExpunge: BulkExpunge.Interface, Sendable {
        public protocol Interface {
            func create(
                appId: String,
                _ headers: Svix.API.App.Msg.BulkExpunge.Request.CreateHeaders,
                _ request: Svix.API.App.Msg.BulkExpunge.Request.Create
            ) async throws(Svix.Failure) -> Svix.BulkExpungeContentsOut
        }
    }
}

extension Svix.API.App.Msg.BulkExpunge: HTTP.Interface {}

extension Svix.API.App.Msg.BulkExpunge.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "msg/bulk-expunge"
        HTTP.Header.record(Svix.API.App.Msg.BulkExpunge.Request.CreateHeaders.self)
        HTTP.Body.json(Svix.API.App.Msg.BulkExpunge.Request.Create.self)
    }
}

extension Svix.API.App.Msg.BulkExpunge {
    public enum Request {}
}

extension Svix.API.App.Msg.BulkExpunge.Request {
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

extension Svix.API.App.Msg.BulkExpunge.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ids: [String]?

        public init(ids: [String]? = nil) {
            self.ids = ids
        }
    }
}
