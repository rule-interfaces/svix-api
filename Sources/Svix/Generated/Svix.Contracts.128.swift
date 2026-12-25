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

extension Svix.API.Stream.Sink.Secret {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rotate: Rotate.Interface, Sendable {
        public protocol Interface {
            func create(
                streamId: String,
                sinkId: String,
                _ headers: Svix.API.Stream.Sink.Secret.Rotate.Request.CreateHeaders,
                _ request: Svix.API.Stream.Sink.Secret.Rotate.Request.Create
            ) async throws(Svix.Failure) -> Svix.SinkSecretRotateOut
        }
    }
}

extension Svix.API.Stream.Sink.Secret.Rotate: HTTP.Interface {}

extension Svix.API.Stream.Sink.Secret.Rotate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/stream"
        \.streamId
        "sink"
        \.sinkId
        "secret/rotate"
        HTTP.Header.record(Svix.API.Stream.Sink.Secret.Rotate.Request.CreateHeaders.self)
        HTTP.Body.json(Svix.API.Stream.Sink.Secret.Rotate.Request.Create.self)
    }
}

extension Svix.API.Stream.Sink.Secret.Rotate {
    public enum Request {}
}

extension Svix.API.Stream.Sink.Secret.Rotate.Request {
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

extension Svix.API.Stream.Sink.Secret.Rotate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var key: String?
        @Named("gracePeriodSeconds")
        public var gracePeriodSeconds: Int64?

        public init(key: String? = nil, gracePeriodSeconds: Int64? = nil) {
            self.key = key
            self.gracePeriodSeconds = gracePeriodSeconds
        }
    }
}
