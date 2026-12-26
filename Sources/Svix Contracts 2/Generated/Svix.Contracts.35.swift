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

extension SvixContracts2.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var latest: SvixContracts2.Stream.Events.Latest { get }
            func callAsFunction(
                streamId: String,
                _ headers: SvixContracts2.Stream.Events.RequestValues.CallAsFunctionHeaders,
                _ request: SvixContracts2.Stream.Events.RequestValues.CallAsFunction
            ) async throws(Svix.Failure) -> JSON
        }
    }
}

extension SvixContracts2.Stream.Events: HTTP.Interface {}

extension SvixContracts2.Stream.Events.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/stream"
        \.streamId
        "events"
        HTTP.Header.record(SvixContracts2.Stream.Events.RequestValues.CallAsFunctionHeaders.self)
        HTTP.Body.json(SvixContracts2.Stream.Events.RequestValues.CallAsFunction.self)
    }
}

extension SvixContracts2.Stream.Events {
    public enum RequestValues {}
}

extension SvixContracts2.Stream.Events.RequestValues {
    public struct CallAsFunctionHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts2.Stream.Events.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var events: [Svix.EventIn]
        public var stream: Svix.StreamIn?

        public init(events: [Svix.EventIn], stream: Svix.StreamIn? = nil) {
            self.events = events
            self.stream = stream
        }
    }
}

extension SvixContracts2.Stream.Events.RequestValues.CallAsFunctionHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts2.Stream.Events.RequestValues.CallAsFunctionHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
