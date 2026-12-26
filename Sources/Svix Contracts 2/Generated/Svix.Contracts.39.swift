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

extension SvixContracts2.Stream.Transformations.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Simulate: Simulate.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: SvixContracts2.Stream.Transformations.V2.Simulate.Request.CreateHeaders,
                _ request: SvixContracts2.Stream.Transformations.V2.Simulate.Request.Create
            ) async throws(Svix.Failure) -> Svix.StreamTransformationSimulateV2Out
        }
    }
}

extension SvixContracts2.Stream.Transformations.V2.Simulate: HTTP.Interface {}

extension SvixContracts2.Stream.Transformations.V2.Simulate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/stream/transformations/v2/simulate"
        HTTP.Header.record(SvixContracts2.Stream.Transformations.V2.Simulate.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts2.Stream.Transformations.V2.Simulate.Request.Create.self)
    }
}

extension SvixContracts2.Stream.Transformations.V2.Simulate {
    public enum Request {}
}

extension SvixContracts2.Stream.Transformations.V2.Simulate.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts2.Stream.Transformations.V2.Simulate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: SvixContracts2.Stream.Transformations.V2.Simulate.Request.Create.TypeValue
        public var code: String
        public var events: [Svix.EventIn]

        public init(type: SvixContracts2.Stream.Transformations.V2.Simulate.Request.Create.TypeValue, code: String, events: [Svix.EventIn]) {
            self.type = type
            self.code = code
            self.events = events
        }
    }
}

extension SvixContracts2.Stream.Transformations.V2.Simulate.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts2.Stream.Transformations.V2.Simulate.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts2.Stream.Transformations.V2.Simulate.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "http": .http
            case "otelTracing": .otelTracing
            case "amazonS3": .amazonS3
            case "azureBlobStorage": .azureBlobStorage
            case "googleCloudStorage": .googleCloudStorage
            case "googleCloudPubSub": .googleCloudPubSub
            case "bigQuery": .bigQuery
            case "clickhouse": .clickhouse
            case "eventBridge": .eventBridge
            case "rabbitMq": .rabbitMq
            case "postgres": .postgres
            case "sns": .sns
            case "sqs": .sqs
            case "elasticSearch": .elasticSearch
            case "postHog": .postHog
            case "segment": .segment
            case "azureServiceBus": .azureServiceBus
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "http"
        case .otelTracing: "otelTracing"
        case .amazonS3: "amazonS3"
        case .azureBlobStorage: "azureBlobStorage"
        case .googleCloudStorage: "googleCloudStorage"
        case .googleCloudPubSub: "googleCloudPubSub"
        case .bigQuery: "bigQuery"
        case .clickhouse: "clickhouse"
        case .eventBridge: "eventBridge"
        case .rabbitMq: "rabbitMq"
        case .postgres: "postgres"
        case .sns: "sns"
        case .sqs: "sqs"
        case .elasticSearch: "elasticSearch"
        case .postHog: "postHog"
        case .segment: "segment"
        case .azureServiceBus: "azureServiceBus"
        case .other(let value): value
        }
    }
}

extension SvixContracts2.Stream.Transformations.V2.Simulate.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case otelTracing
        case amazonS3
        case azureBlobStorage
        case googleCloudStorage
        case googleCloudPubSub
        case bigQuery
        case clickhouse
        case eventBridge
        case rabbitMq
        case postgres
        case sns
        case sqs
        case elasticSearch
        case postHog
        case segment
        case azureServiceBus
        case other(String)
    }
}
