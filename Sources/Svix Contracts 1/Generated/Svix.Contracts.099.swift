import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Svix_Types

extension SvixContracts1.App {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Destination: Destination.Interface, Sendable {
        public protocol Interface {
            var transformation: SvixContracts1.App.Destination.Transformation { get }
            var secret: SvixContracts1.App.Destination.Secret { get }
            var headers: SvixContracts1.App.Destination.Headers { get }
            var lastAckedEvent: SvixContracts1.App.Destination.LastAckedEvent { get }
            var nextEvent: SvixContracts1.App.Destination.NextEvent { get }
            var attempt: SvixContracts1.App.Destination.Attempt { get }
            var pollingEndpoint: SvixContracts1.App.Destination.PollingEndpoint { get }
            func get(appId: String, _ query: SvixContracts1.App.Destination.Request.GetAppIdQuery) async throws(Svix.Failure) -> Svix.ListResponseDestinationOut
            func create(
                appId: String,
                _ headers: SvixContracts1.App.Destination.Request.CreateHeaders,
                _ request: SvixContracts1.App.Destination.Request.Create
            ) async throws(Svix.Failure) -> Svix.DestinationOut
            func get(appId: String, destinationId: String) async throws(Svix.Failure) -> Svix.DestinationOut
            func replace(
                appId: String,
                destinationId: String,
                _ request: SvixContracts1.App.Destination.Request.Replace
            ) async throws(Svix.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Svix.DestinationOut>
            func update(appId: String, destinationId: String, _ request: SvixContracts1.App.Destination.Request.Update) async throws(Svix.Failure) -> Svix.DestinationOut
            func delete(appId: String, destinationId: String) async throws(Svix.Failure)
            func sendExample(
                appId: String,
                destinationId: String,
                _ headers: SvixContracts1.App.Destination.Request.SendExampleHeaders,
                _ request: SvixContracts1.App.Destination.Request.SendExample
            ) async throws(Svix.Failure) -> JSON
            func forceRetry(appId: String, destinationId: String, _ headers: SvixContracts1.App.Destination.Request.ForceRetryHeaders) async throws(Svix.Failure)
            func skip(
                appId: String,
                destinationId: String,
                _ query: SvixContracts1.App.Destination.Request.SkipQuery,
                _ headers: SvixContracts1.App.Destination.Request.SkipHeaders,
                _ request: SvixContracts1.App.Destination.Request.Skip
            ) async throws(Svix.Failure)
        }
    }
}

extension SvixContracts1.App.Destination: HTTP.Interface {}

extension SvixContracts1.App.Destination.GetAppIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "destination"
        HTTP.Query.form(SvixContracts1.App.Destination.Request.GetAppIdQuery.self)
    }
}

extension SvixContracts1.App.Destination.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "destination"
        HTTP.Header.record(SvixContracts1.App.Destination.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts1.App.Destination.Request.Create.self)
    }
}

extension SvixContracts1.App.Destination.GetAppIdDestinationId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "destination"
        \.destinationId
    }
}

extension SvixContracts1.App.Destination.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/app"
        \.appId
        "destination"
        \.destinationId
        HTTP.Body.json(SvixContracts1.App.Destination.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Svix.DestinationOut.Codec>>, Svix.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Svix.DestinationOut.coder)), or: Svix.Failure.refusal)
    }
}

extension SvixContracts1.App.Destination.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/app"
        \.appId
        "destination"
        \.destinationId
        HTTP.Body.json(SvixContracts1.App.Destination.Request.Update.self)
    }
}

extension SvixContracts1.App.Destination.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/app"
        \.appId
        "destination"
        \.destinationId
    }
}

extension SvixContracts1.App.Destination.SendExample: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "destination"
        \.destinationId
        "send-example"
        HTTP.Header.record(SvixContracts1.App.Destination.Request.SendExampleHeaders.self)
        HTTP.Body.json(SvixContracts1.App.Destination.Request.SendExample.self)
    }
}

extension SvixContracts1.App.Destination.ForceRetry: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "destination"
        \.destinationId
        "force-retry"
        HTTP.Header.record(SvixContracts1.App.Destination.Request.ForceRetryHeaders.self)
    }
}

extension SvixContracts1.App.Destination.Skip: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/app"
        \.appId
        "destination"
        \.destinationId
        "skip"
        HTTP.Query.form(SvixContracts1.App.Destination.Request.SkipQuery.self)
        HTTP.Header.record(SvixContracts1.App.Destination.Request.SkipHeaders.self)
        HTTP.Body.json(SvixContracts1.App.Destination.Request.Skip.self)
    }
}

extension SvixContracts1.App.Destination {
    public enum Request {}
}

extension SvixContracts1.App.Destination.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAppIdQuery: Hashable, Sendable, Form.Coded {
        public var limit: UInt64?
        public var iterator: String?
        public var order: SvixContracts1.App.Destination.Request.GetAppIdQuery.Order?

        public init(limit: UInt64? = nil, iterator: String? = nil, order: SvixContracts1.App.Destination.Request.GetAppIdQuery.Order? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension SvixContracts1.App.Destination.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Destination.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: SvixContracts1.App.Destination.Request.Create.TypeValue
        public var uid: String?
        public var status: SvixContracts1.App.Destination.Request.Create.Status?
        @Named("batchSize")
        public var batchSize: Int64?
        @Named("maxWaitSecs")
        public var maxWaitSecs: Int64?
        @Named("eventTypes")
        public var eventTypes: [String]?
        public var channels: [String]?
        public var metadata: [String: String]?
        public var config: SvixContracts1.App.Destination.Request.Create.Config?

        public init(
            type: SvixContracts1.App.Destination.Request.Create.TypeValue,
            uid: String? = nil,
            status: SvixContracts1.App.Destination.Request.Create.Status? = nil,
            batchSize: Int64? = nil,
            maxWaitSecs: Int64? = nil,
            eventTypes: [String]? = nil,
            channels: [String]? = nil,
            metadata: [String: String]? = nil,
            config: SvixContracts1.App.Destination.Request.Create.Config? = nil
        ) {
            self.type = type
            self.uid = uid
            self.status = status
            self.batchSize = batchSize
            self.maxWaitSecs = maxWaitSecs
            self.eventTypes = eventTypes
            self.channels = channels
            self.metadata = metadata
            self.config = config
        }
    }
}

extension SvixContracts1.App.Destination.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var type: SvixContracts1.App.Destination.Request.Replace.TypeValue
        public var uid: String?
        public var status: SvixContracts1.App.Destination.Request.Replace.Status?
        @Named("batchSize")
        public var batchSize: Int64?
        @Named("maxWaitSecs")
        public var maxWaitSecs: Int64?
        @Named("eventTypes")
        public var eventTypes: [String]?
        public var channels: [String]?
        public var metadata: [String: String]?
        public var config: SvixContracts1.App.Destination.Request.Replace.Config?

        public init(
            type: SvixContracts1.App.Destination.Request.Replace.TypeValue,
            uid: String? = nil,
            status: SvixContracts1.App.Destination.Request.Replace.Status? = nil,
            batchSize: Int64? = nil,
            maxWaitSecs: Int64? = nil,
            eventTypes: [String]? = nil,
            channels: [String]? = nil,
            metadata: [String: String]? = nil,
            config: SvixContracts1.App.Destination.Request.Replace.Config? = nil
        ) {
            self.type = type
            self.uid = uid
            self.status = status
            self.batchSize = batchSize
            self.maxWaitSecs = maxWaitSecs
            self.eventTypes = eventTypes
            self.channels = channels
            self.metadata = metadata
            self.config = config
        }
    }
}

extension SvixContracts1.App.Destination.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var type: SvixContracts1.App.Destination.Request.Update.TypeValue
        public var uid: String?
        public var status: SvixContracts1.App.Destination.Request.Update.Status?
        @Named("batchSize")
        public var batchSize: Int64?
        @Named("maxWaitSecs")
        public var maxWaitSecs: Int64?
        @Named("eventTypes")
        public var eventTypes: [String]?
        public var channels: [String]?
        public var metadata: [String: String]?
        public var config: SvixContracts1.App.Destination.Request.Update.Config?

        public init(
            type: SvixContracts1.App.Destination.Request.Update.TypeValue,
            uid: String? = nil,
            status: SvixContracts1.App.Destination.Request.Update.Status? = nil,
            batchSize: Int64? = nil,
            maxWaitSecs: Int64? = nil,
            eventTypes: [String]? = nil,
            channels: [String]? = nil,
            metadata: [String: String]? = nil,
            config: SvixContracts1.App.Destination.Request.Update.Config? = nil
        ) {
            self.type = type
            self.uid = uid
            self.status = status
            self.batchSize = batchSize
            self.maxWaitSecs = maxWaitSecs
            self.eventTypes = eventTypes
            self.channels = channels
            self.metadata = metadata
            self.config = config
        }
    }
}

extension SvixContracts1.App.Destination.Request {
    public struct SendExampleHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Destination.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendExample: Hashable, Sendable, JSON.Coded {
        @Named("eventType")
        public var eventType: String
        @Named("exampleIndex")
        public var exampleIndex: UInt?

        public init(eventType: String, exampleIndex: UInt? = nil) {
            self.eventType = eventType
            self.exampleIndex = exampleIndex
        }
    }
}

extension SvixContracts1.App.Destination.Request {
    public struct ForceRetryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Destination.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SkipQuery: Hashable, Sendable, Form.Coded {
        public var iterator: String?

        public init(iterator: String? = nil) {
            self.iterator = iterator
        }
    }
}

extension SvixContracts1.App.Destination.Request {
    public struct SkipHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Destination.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Skip: Hashable, Sendable, JSON.Coded {
        public var iterator: String?

        public init(iterator: String? = nil) {
            self.iterator = iterator
        }
    }
}

extension SvixContracts1.App.Destination.Request.GetAppIdQuery.Order {
    public var description: String { rawValue }
}

extension SvixContracts1.App.Destination.Request.GetAppIdQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ascending
        case descending
    }
}

extension SvixContracts1.App.Destination.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.App.Destination.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Destination.Request.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension SvixContracts1.App.Destination.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pollingEndpoint": .pollingEndpoint
            case "azureBlobStorage": .azureBlobStorage
            case "otelTracing": .otelTracing
            case "fifoEndpoint": .fifoEndpoint
            case "amazonS3": .amazonS3
            case "googleCloudStorage": .googleCloudStorage
            case "googleCloudPubSub": .googleCloudPubSub
            case "sqs": .sqs
            case "sns": .sns
            case "bigQuery": .bigQuery
            case "clickhouse": .clickhouse
            case "eventBridge": .eventBridge
            case "snowflake": .snowflake
            case "rabbitMq": .rabbitMq
            case "redshift": .redshift
            case "postgres": .postgres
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
        case .pollingEndpoint: "pollingEndpoint"
        case .azureBlobStorage: "azureBlobStorage"
        case .otelTracing: "otelTracing"
        case .fifoEndpoint: "fifoEndpoint"
        case .amazonS3: "amazonS3"
        case .googleCloudStorage: "googleCloudStorage"
        case .googleCloudPubSub: "googleCloudPubSub"
        case .sqs: "sqs"
        case .sns: "sns"
        case .bigQuery: "bigQuery"
        case .clickhouse: "clickhouse"
        case .eventBridge: "eventBridge"
        case .snowflake: "snowflake"
        case .rabbitMq: "rabbitMq"
        case .redshift: "redshift"
        case .postgres: "postgres"
        case .elasticSearch: "elasticSearch"
        case .postHog: "postHog"
        case .segment: "segment"
        case .azureServiceBus: "azureServiceBus"
        case .other(let value): value
        }
    }
}

extension SvixContracts1.App.Destination.Request.Create.Config {
    public static var coder: Svix.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Svix.has(json, ["credentials", "datasetId", "projectId", "tableId"]) { return .bigQueryConfigIn(try Svix.BigQueryConfigIn.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["credentials", "projectId", "topicId"]) { return .googleCloudPubSubConfigIn(try Svix.GoogleCloudPubSubConfigIn.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["account", "container"]) { return .azureBlobStorageConfigIn(try Svix.AzureBlobStorageConfigIn.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["bucket", "credentials"]) { return .googleCloudStorageConfigIn(try Svix.GoogleCloudStorageConfigIn.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["tableName", "url"]) {
                    do throws(JSON.Error) {
                        return .clickhouseConfigIn(try Svix.ClickhouseConfigIn.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["accountIdentifier", "userId"]) { return .snowflakeConfigIn(try Svix.SnowflakeConfigIn.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["routingKey", "uri"]) { return .rabbitMqConfigIn(try Svix.RabbitMqConfigIn.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["tableName", "url"]) { return .postgresConfigIn(try Svix.PostgresConfigIn.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["indexName", "url"]) { return .elasticSearchConfigIn(try Svix.ElasticSearchConfigIn.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["domain", "projectToken"]) { return .postHogConfigIn(try Svix.PostHogConfigIn.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["host", "writeKey"]) { return .segmentSinkConfigIn(try Svix.SegmentSinkConfigIn.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["auth", "queueOrTopic"]) { return .azureServiceBusConfigIn(try Svix.AzureServiceBusConfigIn.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["url"]) {
                    do throws(JSON.Error) {
                        return .otelTracingConfigIn(try Svix.OtelTracingConfigIn.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["url"]) { return .fifoEndpointConfigIn(try Svix.FifoEndpointConfigIn.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["bucket"]) { return .s3ConfigIn(try Svix.S3ConfigIn.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["queueUrl"]) { return .sqsConfigIn(try Svix.SqsConfigIn.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["topicArn"]) { return .snsConfigIn(try Svix.SnsConfigIn.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["eventBusName"]) { return .eventBridgeConfigIn(try Svix.EventBridgeConfigIn.coder.parse(json: json)) }
                if json.isObject { return .redshiftConfigIn(try Svix.RedshiftConfigIn.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .azureBlobStorageConfigIn(let value): try Svix.AzureBlobStorageConfigIn.coder.json(value)
                case .otelTracingConfigIn(let value): try Svix.OtelTracingConfigIn.coder.json(value)
                case .fifoEndpointConfigIn(let value): try Svix.FifoEndpointConfigIn.coder.json(value)
                case .s3ConfigIn(let value): try Svix.S3ConfigIn.coder.json(value)
                case .googleCloudStorageConfigIn(let value): try Svix.GoogleCloudStorageConfigIn.coder.json(value)
                case .googleCloudPubSubConfigIn(let value): try Svix.GoogleCloudPubSubConfigIn.coder.json(value)
                case .sqsConfigIn(let value): try Svix.SqsConfigIn.coder.json(value)
                case .snsConfigIn(let value): try Svix.SnsConfigIn.coder.json(value)
                case .bigQueryConfigIn(let value): try Svix.BigQueryConfigIn.coder.json(value)
                case .clickhouseConfigIn(let value): try Svix.ClickhouseConfigIn.coder.json(value)
                case .eventBridgeConfigIn(let value): try Svix.EventBridgeConfigIn.coder.json(value)
                case .snowflakeConfigIn(let value): try Svix.SnowflakeConfigIn.coder.json(value)
                case .rabbitMqConfigIn(let value): try Svix.RabbitMqConfigIn.coder.json(value)
                case .redshiftConfigIn(let value): try Svix.RedshiftConfigIn.coder.json(value)
                case .postgresConfigIn(let value): try Svix.PostgresConfigIn.coder.json(value)
                case .elasticSearchConfigIn(let value): try Svix.ElasticSearchConfigIn.coder.json(value)
                case .postHogConfigIn(let value): try Svix.PostHogConfigIn.coder.json(value)
                case .segmentSinkConfigIn(let value): try Svix.SegmentSinkConfigIn.coder.json(value)
                case .azureServiceBusConfigIn(let value): try Svix.AzureServiceBusConfigIn.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension SvixContracts1.App.Destination.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension SvixContracts1.App.Destination.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pollingEndpoint
        case azureBlobStorage
        case otelTracing
        case fifoEndpoint
        case amazonS3
        case googleCloudStorage
        case googleCloudPubSub
        case sqs
        case sns
        case bigQuery
        case clickhouse
        case eventBridge
        case snowflake
        case rabbitMq
        case redshift
        case postgres
        case elasticSearch
        case postHog
        case segment
        case azureServiceBus
        case other(String)
    }
}

extension SvixContracts1.App.Destination.Request.Create {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case azureBlobStorageConfigIn(Svix.AzureBlobStorageConfigIn)
        indirect case otelTracingConfigIn(Svix.OtelTracingConfigIn)
        indirect case fifoEndpointConfigIn(Svix.FifoEndpointConfigIn)
        indirect case s3ConfigIn(Svix.S3ConfigIn)
        indirect case googleCloudStorageConfigIn(Svix.GoogleCloudStorageConfigIn)
        indirect case googleCloudPubSubConfigIn(Svix.GoogleCloudPubSubConfigIn)
        indirect case sqsConfigIn(Svix.SqsConfigIn)
        indirect case snsConfigIn(Svix.SnsConfigIn)
        indirect case bigQueryConfigIn(Svix.BigQueryConfigIn)
        indirect case clickhouseConfigIn(Svix.ClickhouseConfigIn)
        indirect case eventBridgeConfigIn(Svix.EventBridgeConfigIn)
        indirect case snowflakeConfigIn(Svix.SnowflakeConfigIn)
        indirect case rabbitMqConfigIn(Svix.RabbitMqConfigIn)
        indirect case redshiftConfigIn(Svix.RedshiftConfigIn)
        indirect case postgresConfigIn(Svix.PostgresConfigIn)
        indirect case elasticSearchConfigIn(Svix.ElasticSearchConfigIn)
        indirect case postHogConfigIn(Svix.PostHogConfigIn)
        indirect case segmentSinkConfigIn(Svix.SegmentSinkConfigIn)
        indirect case azureServiceBusConfigIn(Svix.AzureServiceBusConfigIn)
        case other(JSON)
    }
}

extension SvixContracts1.App.Destination.Request.Replace.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension SvixContracts1.App.Destination.Request.Replace.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pollingEndpoint": .pollingEndpoint
            case "azureBlobStorage": .azureBlobStorage
            case "otelTracing": .otelTracing
            case "fifoEndpoint": .fifoEndpoint
            case "amazonS3": .amazonS3
            case "googleCloudStorage": .googleCloudStorage
            case "googleCloudPubSub": .googleCloudPubSub
            case "sqs": .sqs
            case "sns": .sns
            case "bigQuery": .bigQuery
            case "clickhouse": .clickhouse
            case "eventBridge": .eventBridge
            case "snowflake": .snowflake
            case "rabbitMq": .rabbitMq
            case "redshift": .redshift
            case "postgres": .postgres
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
        case .pollingEndpoint: "pollingEndpoint"
        case .azureBlobStorage: "azureBlobStorage"
        case .otelTracing: "otelTracing"
        case .fifoEndpoint: "fifoEndpoint"
        case .amazonS3: "amazonS3"
        case .googleCloudStorage: "googleCloudStorage"
        case .googleCloudPubSub: "googleCloudPubSub"
        case .sqs: "sqs"
        case .sns: "sns"
        case .bigQuery: "bigQuery"
        case .clickhouse: "clickhouse"
        case .eventBridge: "eventBridge"
        case .snowflake: "snowflake"
        case .rabbitMq: "rabbitMq"
        case .redshift: "redshift"
        case .postgres: "postgres"
        case .elasticSearch: "elasticSearch"
        case .postHog: "postHog"
        case .segment: "segment"
        case .azureServiceBus: "azureServiceBus"
        case .other(let value): value
        }
    }
}

extension SvixContracts1.App.Destination.Request.Replace.Config {
    public static var coder: Svix.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Svix.has(json, ["credentials", "datasetId", "projectId", "tableId"]) { return .bigQueryConfigIn(try Svix.BigQueryConfigIn.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["credentials", "projectId", "topicId"]) { return .googleCloudPubSubConfigIn(try Svix.GoogleCloudPubSubConfigIn.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["account", "container"]) { return .azureBlobStorageConfigIn(try Svix.AzureBlobStorageConfigIn.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["bucket", "credentials"]) { return .googleCloudStorageConfigIn(try Svix.GoogleCloudStorageConfigIn.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["tableName", "url"]) {
                    do throws(JSON.Error) {
                        return .clickhouseConfigIn(try Svix.ClickhouseConfigIn.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["accountIdentifier", "userId"]) { return .snowflakeConfigIn(try Svix.SnowflakeConfigIn.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["routingKey", "uri"]) { return .rabbitMqConfigIn(try Svix.RabbitMqConfigIn.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["tableName", "url"]) { return .postgresConfigIn(try Svix.PostgresConfigIn.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["indexName", "url"]) { return .elasticSearchConfigIn(try Svix.ElasticSearchConfigIn.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["domain", "projectToken"]) { return .postHogConfigIn(try Svix.PostHogConfigIn.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["host", "writeKey"]) { return .segmentSinkConfigIn(try Svix.SegmentSinkConfigIn.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["auth", "queueOrTopic"]) { return .azureServiceBusConfigIn(try Svix.AzureServiceBusConfigIn.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["url"]) {
                    do throws(JSON.Error) {
                        return .otelTracingConfigIn(try Svix.OtelTracingConfigIn.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["url"]) { return .fifoEndpointConfigIn(try Svix.FifoEndpointConfigIn.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["bucket"]) { return .s3ConfigIn(try Svix.S3ConfigIn.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["queueUrl"]) { return .sqsConfigIn(try Svix.SqsConfigIn.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["topicArn"]) { return .snsConfigIn(try Svix.SnsConfigIn.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["eventBusName"]) { return .eventBridgeConfigIn(try Svix.EventBridgeConfigIn.coder.parse(json: json)) }
                if json.isObject { return .redshiftConfigIn(try Svix.RedshiftConfigIn.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .azureBlobStorageConfigIn(let value): try Svix.AzureBlobStorageConfigIn.coder.json(value)
                case .otelTracingConfigIn(let value): try Svix.OtelTracingConfigIn.coder.json(value)
                case .fifoEndpointConfigIn(let value): try Svix.FifoEndpointConfigIn.coder.json(value)
                case .s3ConfigIn(let value): try Svix.S3ConfigIn.coder.json(value)
                case .googleCloudStorageConfigIn(let value): try Svix.GoogleCloudStorageConfigIn.coder.json(value)
                case .googleCloudPubSubConfigIn(let value): try Svix.GoogleCloudPubSubConfigIn.coder.json(value)
                case .sqsConfigIn(let value): try Svix.SqsConfigIn.coder.json(value)
                case .snsConfigIn(let value): try Svix.SnsConfigIn.coder.json(value)
                case .bigQueryConfigIn(let value): try Svix.BigQueryConfigIn.coder.json(value)
                case .clickhouseConfigIn(let value): try Svix.ClickhouseConfigIn.coder.json(value)
                case .eventBridgeConfigIn(let value): try Svix.EventBridgeConfigIn.coder.json(value)
                case .snowflakeConfigIn(let value): try Svix.SnowflakeConfigIn.coder.json(value)
                case .rabbitMqConfigIn(let value): try Svix.RabbitMqConfigIn.coder.json(value)
                case .redshiftConfigIn(let value): try Svix.RedshiftConfigIn.coder.json(value)
                case .postgresConfigIn(let value): try Svix.PostgresConfigIn.coder.json(value)
                case .elasticSearchConfigIn(let value): try Svix.ElasticSearchConfigIn.coder.json(value)
                case .postHogConfigIn(let value): try Svix.PostHogConfigIn.coder.json(value)
                case .segmentSinkConfigIn(let value): try Svix.SegmentSinkConfigIn.coder.json(value)
                case .azureServiceBusConfigIn(let value): try Svix.AzureServiceBusConfigIn.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension SvixContracts1.App.Destination.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension SvixContracts1.App.Destination.Request.Replace {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pollingEndpoint
        case azureBlobStorage
        case otelTracing
        case fifoEndpoint
        case amazonS3
        case googleCloudStorage
        case googleCloudPubSub
        case sqs
        case sns
        case bigQuery
        case clickhouse
        case eventBridge
        case snowflake
        case rabbitMq
        case redshift
        case postgres
        case elasticSearch
        case postHog
        case segment
        case azureServiceBus
        case other(String)
    }
}

extension SvixContracts1.App.Destination.Request.Replace {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case azureBlobStorageConfigIn(Svix.AzureBlobStorageConfigIn)
        indirect case otelTracingConfigIn(Svix.OtelTracingConfigIn)
        indirect case fifoEndpointConfigIn(Svix.FifoEndpointConfigIn)
        indirect case s3ConfigIn(Svix.S3ConfigIn)
        indirect case googleCloudStorageConfigIn(Svix.GoogleCloudStorageConfigIn)
        indirect case googleCloudPubSubConfigIn(Svix.GoogleCloudPubSubConfigIn)
        indirect case sqsConfigIn(Svix.SqsConfigIn)
        indirect case snsConfigIn(Svix.SnsConfigIn)
        indirect case bigQueryConfigIn(Svix.BigQueryConfigIn)
        indirect case clickhouseConfigIn(Svix.ClickhouseConfigIn)
        indirect case eventBridgeConfigIn(Svix.EventBridgeConfigIn)
        indirect case snowflakeConfigIn(Svix.SnowflakeConfigIn)
        indirect case rabbitMqConfigIn(Svix.RabbitMqConfigIn)
        indirect case redshiftConfigIn(Svix.RedshiftConfigIn)
        indirect case postgresConfigIn(Svix.PostgresConfigIn)
        indirect case elasticSearchConfigIn(Svix.ElasticSearchConfigIn)
        indirect case postHogConfigIn(Svix.PostHogConfigIn)
        indirect case segmentSinkConfigIn(Svix.SegmentSinkConfigIn)
        indirect case azureServiceBusConfigIn(Svix.AzureServiceBusConfigIn)
        case other(JSON)
    }
}

extension SvixContracts1.App.Destination.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension SvixContracts1.App.Destination.Request.Update.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pollingEndpoint": .pollingEndpoint
            case "azureBlobStorage": .azureBlobStorage
            case "otelTracing": .otelTracing
            case "fifoEndpoint": .fifoEndpoint
            case "amazonS3": .amazonS3
            case "googleCloudStorage": .googleCloudStorage
            case "googleCloudPubSub": .googleCloudPubSub
            case "sqs": .sqs
            case "sns": .sns
            case "bigQuery": .bigQuery
            case "clickhouse": .clickhouse
            case "eventBridge": .eventBridge
            case "snowflake": .snowflake
            case "rabbitMq": .rabbitMq
            case "redshift": .redshift
            case "postgres": .postgres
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
        case .pollingEndpoint: "pollingEndpoint"
        case .azureBlobStorage: "azureBlobStorage"
        case .otelTracing: "otelTracing"
        case .fifoEndpoint: "fifoEndpoint"
        case .amazonS3: "amazonS3"
        case .googleCloudStorage: "googleCloudStorage"
        case .googleCloudPubSub: "googleCloudPubSub"
        case .sqs: "sqs"
        case .sns: "sns"
        case .bigQuery: "bigQuery"
        case .clickhouse: "clickhouse"
        case .eventBridge: "eventBridge"
        case .snowflake: "snowflake"
        case .rabbitMq: "rabbitMq"
        case .redshift: "redshift"
        case .postgres: "postgres"
        case .elasticSearch: "elasticSearch"
        case .postHog: "postHog"
        case .segment: "segment"
        case .azureServiceBus: "azureServiceBus"
        case .other(let value): value
        }
    }
}

extension SvixContracts1.App.Destination.Request.Update.Config {
    public static var coder: Svix.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .azureBlobStorageConfigPatch(try Svix.AzureBlobStorageConfigPatch.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .otelTracingConfigPatch(try Svix.OtelTracingConfigPatch.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .sinkHttpConfigPatch(try Svix.SinkHttpConfigPatch.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .s3ConfigPatch(try Svix.S3ConfigPatch.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .googleCloudStorageConfigPatch(try Svix.GoogleCloudStorageConfigPatch.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .googleCloudPubSubConfigPatch(try Svix.GoogleCloudPubSubConfigPatch.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .sqsConfigPatch(try Svix.SqsConfigPatch.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .snsConfigPatch(try Svix.SnsConfigPatch.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .bigQueryConfigPatch(try Svix.BigQueryConfigPatch.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .clickhouseConfigPatch(try Svix.ClickhouseConfigPatch.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .eventBridgeConfigPatch(try Svix.EventBridgeConfigPatch.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .snowflakeConfigPatch(try Svix.SnowflakeConfigPatch.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .rabbitMqConfigPatch(try Svix.RabbitMqConfigPatch.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .redshiftConfigPatch(try Svix.RedshiftConfigPatch.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .postgresConfigPatch(try Svix.PostgresConfigPatch.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .elasticSearchConfigPatch(try Svix.ElasticSearchConfigPatch.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .postHogConfigPatch(try Svix.PostHogConfigPatch.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .segmentSinkConfigPatch(try Svix.SegmentSinkConfigPatch.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .azureServiceBusConfigPatch(try Svix.AzureServiceBusConfigPatch.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .azureBlobStorageConfigPatch(let value): try Svix.AzureBlobStorageConfigPatch.coder.json(value)
                case .otelTracingConfigPatch(let value): try Svix.OtelTracingConfigPatch.coder.json(value)
                case .sinkHttpConfigPatch(let value): try Svix.SinkHttpConfigPatch.coder.json(value)
                case .s3ConfigPatch(let value): try Svix.S3ConfigPatch.coder.json(value)
                case .googleCloudStorageConfigPatch(let value): try Svix.GoogleCloudStorageConfigPatch.coder.json(value)
                case .googleCloudPubSubConfigPatch(let value): try Svix.GoogleCloudPubSubConfigPatch.coder.json(value)
                case .sqsConfigPatch(let value): try Svix.SqsConfigPatch.coder.json(value)
                case .snsConfigPatch(let value): try Svix.SnsConfigPatch.coder.json(value)
                case .bigQueryConfigPatch(let value): try Svix.BigQueryConfigPatch.coder.json(value)
                case .clickhouseConfigPatch(let value): try Svix.ClickhouseConfigPatch.coder.json(value)
                case .eventBridgeConfigPatch(let value): try Svix.EventBridgeConfigPatch.coder.json(value)
                case .snowflakeConfigPatch(let value): try Svix.SnowflakeConfigPatch.coder.json(value)
                case .rabbitMqConfigPatch(let value): try Svix.RabbitMqConfigPatch.coder.json(value)
                case .redshiftConfigPatch(let value): try Svix.RedshiftConfigPatch.coder.json(value)
                case .postgresConfigPatch(let value): try Svix.PostgresConfigPatch.coder.json(value)
                case .elasticSearchConfigPatch(let value): try Svix.ElasticSearchConfigPatch.coder.json(value)
                case .postHogConfigPatch(let value): try Svix.PostHogConfigPatch.coder.json(value)
                case .segmentSinkConfigPatch(let value): try Svix.SegmentSinkConfigPatch.coder.json(value)
                case .azureServiceBusConfigPatch(let value): try Svix.AzureServiceBusConfigPatch.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension SvixContracts1.App.Destination.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension SvixContracts1.App.Destination.Request.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pollingEndpoint
        case azureBlobStorage
        case otelTracing
        case fifoEndpoint
        case amazonS3
        case googleCloudStorage
        case googleCloudPubSub
        case sqs
        case sns
        case bigQuery
        case clickhouse
        case eventBridge
        case snowflake
        case rabbitMq
        case redshift
        case postgres
        case elasticSearch
        case postHog
        case segment
        case azureServiceBus
        case other(String)
    }
}

extension SvixContracts1.App.Destination.Request.Update {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case azureBlobStorageConfigPatch(Svix.AzureBlobStorageConfigPatch)
        indirect case otelTracingConfigPatch(Svix.OtelTracingConfigPatch)
        indirect case sinkHttpConfigPatch(Svix.SinkHttpConfigPatch)
        indirect case s3ConfigPatch(Svix.S3ConfigPatch)
        indirect case googleCloudStorageConfigPatch(Svix.GoogleCloudStorageConfigPatch)
        indirect case googleCloudPubSubConfigPatch(Svix.GoogleCloudPubSubConfigPatch)
        indirect case sqsConfigPatch(Svix.SqsConfigPatch)
        indirect case snsConfigPatch(Svix.SnsConfigPatch)
        indirect case bigQueryConfigPatch(Svix.BigQueryConfigPatch)
        indirect case clickhouseConfigPatch(Svix.ClickhouseConfigPatch)
        indirect case eventBridgeConfigPatch(Svix.EventBridgeConfigPatch)
        indirect case snowflakeConfigPatch(Svix.SnowflakeConfigPatch)
        indirect case rabbitMqConfigPatch(Svix.RabbitMqConfigPatch)
        indirect case redshiftConfigPatch(Svix.RedshiftConfigPatch)
        indirect case postgresConfigPatch(Svix.PostgresConfigPatch)
        indirect case elasticSearchConfigPatch(Svix.ElasticSearchConfigPatch)
        indirect case postHogConfigPatch(Svix.PostHogConfigPatch)
        indirect case segmentSinkConfigPatch(Svix.SegmentSinkConfigPatch)
        indirect case azureServiceBusConfigPatch(Svix.AzureServiceBusConfigPatch)
        case other(JSON)
    }
}

extension SvixContracts1.App.Destination.Request.SendExampleHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.App.Destination.Request.SendExampleHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Destination.Request.ForceRetryHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.App.Destination.Request.ForceRetryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts1.App.Destination.Request.SkipHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts1.App.Destination.Request.SkipHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
