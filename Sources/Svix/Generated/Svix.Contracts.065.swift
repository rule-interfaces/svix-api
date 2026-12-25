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
import JSON

extension Svix.API.App.Msg {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExpungeAllContents: ExpungeAllContents.Interface, Sendable {
        public protocol Interface {
            func create(appId: String, _ headers: Svix.API.App.Msg.ExpungeAllContents.Request.CreateHeaders) async throws(Svix.Failure) -> Svix.ExpungeAllContentsOut
        }
    }
}

extension Svix.API.App.Msg.ExpungeAllContents: HTTP.Interface {}

extension Svix.API.App.Msg.ExpungeAllContents.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "msg/expunge-all-contents"
        HTTP.Header.record(Svix.API.App.Msg.ExpungeAllContents.Request.CreateHeaders.self)
    }
}

extension Svix.API.App.Msg.ExpungeAllContents {
    public enum Request {}
}

extension Svix.API.App.Msg.ExpungeAllContents.Request {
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
