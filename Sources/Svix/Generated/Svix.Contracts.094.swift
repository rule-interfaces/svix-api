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

extension Svix.API.App.Poller {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Consumer: Consumer.Interface, Sendable {
        public protocol Interface {
            func seek(
                appId: String,
                sinkId: String,
                consumerId: String,
                _ headers: Svix.API.App.Poller.Consumer.Request.SeekHeaders,
                _ request: Svix.API.App.Poller.Consumer.Request.Seek
            ) async throws(Svix.Failure) -> Svix.PollingEndpointConsumerSeekOut
            func get(appId: String, sinkId: String, consumerId: String, _ query: Svix.API.App.Poller.Consumer.Request.GetQuery) async throws(Svix.Failure) -> Svix.PollingEndpointOut
        }
    }
}

extension Svix.API.App.Poller.Consumer: HTTP.Interface {}

extension Svix.API.App.Poller.Consumer.Seek: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "poller"
        \.sinkId
        "consumer"
        \.consumerId
        "seek"
        HTTP.Header.record(Svix.API.App.Poller.Consumer.Request.SeekHeaders.self)
        HTTP.Body.json(Svix.API.App.Poller.Consumer.Request.Seek.self)
    }
}

extension Svix.API.App.Poller.Consumer.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "poller"
        \.sinkId
        "consumer"
        \.consumerId
        HTTP.Query.form(Svix.API.App.Poller.Consumer.Request.GetQuery.self)
    }
}

extension Svix.API.App.Poller.Consumer {
    public enum Request {}
}

extension Svix.API.App.Poller.Consumer.Request {
    public struct SeekHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension Svix.API.App.Poller.Consumer.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Seek: Hashable, Sendable, JSON.Coded {
        public var after: String

        public init(after: String) {
            self.after = after
        }
    }
}

extension Svix.API.App.Poller.Consumer.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var iterator: String?

        public init(limit: Int64? = nil, iterator: String? = nil) {
            self.limit = limit
            self.iterator = iterator
        }
    }
}
