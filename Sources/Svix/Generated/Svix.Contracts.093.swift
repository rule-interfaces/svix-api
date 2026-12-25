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

extension Svix.API.App {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Destination: Destination.Interface, Sendable {
        public protocol Interface {
            var transformation: Svix.API.App.Destination.Transformation { get }
            var secret: Svix.API.App.Destination.Secret { get }
            var headers: Svix.API.App.Destination.Headers { get }
            var lastAckedEvent: Svix.API.App.Destination.LastAckedEvent { get }
            var nextEvent: Svix.API.App.Destination.NextEvent { get }
            var attempt: Svix.API.App.Destination.Attempt { get }
            var pollingEndpoint: Svix.API.App.Destination.PollingEndpoint { get }
            func get(appId: String, _ query: Svix.API.App.Destination.Request.GetAppIdQueryQuery) async throws(Svix.Failure) -> Svix.ListResponseDestinationOut
            func create(appId: String, _ headers: Svix.API.App.Destination.Request.CreateHeaders, _ request: Svix.API.App.Destination.Request.Create) async throws(Svix.Failure) -> Svix.DestinationOut
            func get(appId: String, destinationId: String) async throws(Svix.Failure) -> Svix.DestinationOut
            func replace(appId: String, destinationId: String, _ request: Svix.API.App.Destination.Request.Replace) async throws(Svix.Failure) -> Svix.DestinationOut
            func update(appId: String, destinationId: String, _ request: Svix.API.App.Destination.Request.Update) async throws(Svix.Failure) -> Svix.DestinationOut
            func delete(appId: String, destinationId: String) async throws(Svix.Failure)
            func sendExample(
                appId: String,
                destinationId: String,
                _ headers: Svix.API.App.Destination.Request.SendExampleHeaders,
                _ request: Svix.API.App.Destination.Request.SendExample
            ) async throws(Svix.Failure) -> JSON
            func forceRetry(appId: String, destinationId: String, _ headers: Svix.API.App.Destination.Request.ForceRetryHeaders) async throws(Svix.Failure)
            func skip(
                appId: String,
                destinationId: String,
                _ query: Svix.API.App.Destination.Request.SkipQuery,
                _ headers: Svix.API.App.Destination.Request.SkipHeaders,
                _ request: Svix.API.App.Destination.Request.Skip
            ) async throws(Svix.Failure)
        }
    }
}

extension Svix.API.App.Destination: HTTP.Interface {}

extension Svix.API.App.Destination.GetAppIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "destination"
        HTTP.Query.form(Svix.API.App.Destination.Request.GetAppIdQueryQuery.self)
    }
}

extension Svix.API.App.Destination.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "destination"
        HTTP.Header.record(Svix.API.App.Destination.Request.CreateHeaders.self)
        HTTP.Body.json(Svix.API.App.Destination.Request.Create.self)
    }
}

extension Svix.API.App.Destination.GetAppIdDestinationId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "destination"
        \.destinationId
    }
}

extension Svix.API.App.Destination.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/app"
        \.appId
        "destination"
        \.destinationId
        HTTP.Body.json(Svix.API.App.Destination.Request.Replace.self)
    }
}

extension Svix.API.App.Destination.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/app"
        \.appId
        "destination"
        \.destinationId
        HTTP.Body.json(Svix.API.App.Destination.Request.Update.self)
    }
}

extension Svix.API.App.Destination.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/app"
        \.appId
        "destination"
        \.destinationId
    }
}

extension Svix.API.App.Destination.SendExample: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "destination"
        \.destinationId
        "send-example"
        HTTP.Header.record(Svix.API.App.Destination.Request.SendExampleHeaders.self)
        HTTP.Body.json(Svix.API.App.Destination.Request.SendExample.self)
    }
}

extension Svix.API.App.Destination.ForceRetry: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "destination"
        \.destinationId
        "force-retry"
        HTTP.Header.record(Svix.API.App.Destination.Request.ForceRetryHeaders.self)
    }
}

extension Svix.API.App.Destination.Skip: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "destination"
        \.destinationId
        "skip"
        HTTP.Query.form(Svix.API.App.Destination.Request.SkipQuery.self)
        HTTP.Header.record(Svix.API.App.Destination.Request.SkipHeaders.self)
        HTTP.Body.json(Svix.API.App.Destination.Request.Skip.self)
    }
}

extension Svix.API.App.Destination {
    public enum Request {}
}

extension Svix.API.App.Destination.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAppIdQueryQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var iterator: String?
        public var order: Svix.API.App.Destination.Request.GetAppIdQueryQuery.Order?

        public init(limit: Int64? = nil, iterator: String? = nil, order: Svix.API.App.Destination.Request.GetAppIdQueryQuery.Order? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension Svix.API.App.Destination.Request {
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

extension Svix.API.App.Destination.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var uid: String?
        public var status: Svix.API.App.Destination.Request.Create.Status?
        @Named("batchSize")
        public var batchSize: Int64?
        @Named("maxWaitSecs")
        public var maxWaitSecs: Int64?
        @Named("eventTypes")
        public var eventTypes: [String]?
        public var channels: [String]?
        public var metadata: [String: String]?

        public init(
            uid: String? = nil,
            status: Svix.API.App.Destination.Request.Create.Status? = nil,
            batchSize: Int64? = nil,
            maxWaitSecs: Int64? = nil,
            eventTypes: [String]? = nil,
            channels: [String]? = nil,
            metadata: [String: String]? = nil
        ) {
            self.uid = uid
            self.status = status
            self.batchSize = batchSize
            self.maxWaitSecs = maxWaitSecs
            self.eventTypes = eventTypes
            self.channels = channels
            self.metadata = metadata
        }
    }
}

extension Svix.API.App.Destination.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var uid: String?
        public var status: Svix.API.App.Destination.Request.Replace.Status?
        @Named("batchSize")
        public var batchSize: Int64?
        @Named("maxWaitSecs")
        public var maxWaitSecs: Int64?
        @Named("eventTypes")
        public var eventTypes: [String]?
        public var channels: [String]?
        public var metadata: [String: String]?

        public init(
            uid: String? = nil,
            status: Svix.API.App.Destination.Request.Replace.Status? = nil,
            batchSize: Int64? = nil,
            maxWaitSecs: Int64? = nil,
            eventTypes: [String]? = nil,
            channels: [String]? = nil,
            metadata: [String: String]? = nil
        ) {
            self.uid = uid
            self.status = status
            self.batchSize = batchSize
            self.maxWaitSecs = maxWaitSecs
            self.eventTypes = eventTypes
            self.channels = channels
            self.metadata = metadata
        }
    }
}

extension Svix.API.App.Destination.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var uid: String?
        public var status: Svix.API.App.Destination.Request.Update.Status?
        @Named("batchSize")
        public var batchSize: Int64?
        @Named("maxWaitSecs")
        public var maxWaitSecs: Int64?
        @Named("eventTypes")
        public var eventTypes: [String]?
        public var channels: [String]?
        public var metadata: [String: String]?

        public init(
            uid: String? = nil,
            status: Svix.API.App.Destination.Request.Update.Status? = nil,
            batchSize: Int64? = nil,
            maxWaitSecs: Int64? = nil,
            eventTypes: [String]? = nil,
            channels: [String]? = nil,
            metadata: [String: String]? = nil
        ) {
            self.uid = uid
            self.status = status
            self.batchSize = batchSize
            self.maxWaitSecs = maxWaitSecs
            self.eventTypes = eventTypes
            self.channels = channels
            self.metadata = metadata
        }
    }
}

extension Svix.API.App.Destination.Request {
    public struct SendExampleHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension Svix.API.App.Destination.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendExample: Hashable, Sendable, JSON.Coded {
        @Named("eventType")
        public var eventType: String
        @Named("exampleIndex")
        public var exampleIndex: Int64?

        public init(eventType: String, exampleIndex: Int64? = nil) {
            self.eventType = eventType
            self.exampleIndex = exampleIndex
        }
    }
}

extension Svix.API.App.Destination.Request {
    public struct ForceRetryHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension Svix.API.App.Destination.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SkipQuery: Hashable, Sendable, Form.Coded {
        public var iterator: String?

        public init(iterator: String? = nil) {
            self.iterator = iterator
        }
    }
}

extension Svix.API.App.Destination.Request {
    public struct SkipHeaders: Hashable, Sendable, HTTP.Header.Record {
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

extension Svix.API.App.Destination.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Skip: Hashable, Sendable, JSON.Coded {
        public var iterator: String?

        public init(iterator: String? = nil) {
            self.iterator = iterator
        }
    }
}

extension Svix.API.App.Destination.Request.GetAppIdQueryQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded {
        case ascending
        case descending
    }
}

extension Svix.API.App.Destination.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case enabled
        case disabled
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "enabled": .enabled
                case "disabled": .disabled
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .enabled: "enabled"
            case .disabled: "disabled"
            case .other(let value): value
            }
        }
    }
}

extension Svix.API.App.Destination.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case enabled
        case disabled
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "enabled": .enabled
                case "disabled": .disabled
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .enabled: "enabled"
            case .disabled: "disabled"
            case .other(let value): value
            }
        }
    }
}

extension Svix.API.App.Destination.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case enabled
        case disabled
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "enabled": .enabled
                case "disabled": .disabled
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .enabled: "enabled"
            case .disabled: "disabled"
            case .other(let value): value
            }
        }
    }
}
