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

extension SvixContracts2.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sink: Sink.Interface, Sendable {
        public protocol Interface {
            var events: SvixContracts2.Stream.Sink.Events { get }
            var lastAckedEvent: SvixContracts2.Stream.Sink.LastAckedEvent { get }
            var nextEvent: SvixContracts2.Stream.Sink.NextEvent { get }
            var transformation: SvixContracts2.Stream.Sink.Transformation { get }
            var secret: SvixContracts2.Stream.Sink.Secret { get }
            var headers: SvixContracts2.Stream.Sink.Headers { get }
            var attempt: SvixContracts2.Stream.Sink.Attempt { get }
            func get(streamId: String, _ query: SvixContracts2.Stream.Sink.Request.GetStreamIdQuery) async throws(Svix.Failure) -> Svix.ListResponseStreamSinkOut
            func create(
                streamId: String,
                _ headers: SvixContracts2.Stream.Sink.Request.CreateHeaders,
                _ request: SvixContracts2.Stream.Sink.Request.Create
            ) async throws(Svix.Failure) -> Svix.StreamSinkOut
            func get(streamId: String, sinkId: String) async throws(Svix.Failure) -> Svix.StreamSinkOut
            func replace(
                streamId: String,
                sinkId: String,
                _ request: SvixContracts2.Stream.Sink.Request.Replace
            ) async throws(Svix.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Svix.StreamSinkOut>
            func update(streamId: String, sinkId: String, _ request: SvixContracts2.Stream.Sink.Request.Update) async throws(Svix.Failure) -> Svix.StreamSinkOut
            func delete(streamId: String, sinkId: String) async throws(Svix.Failure)
            func sendExample(
                streamId: String,
                sinkId: String,
                _ headers: SvixContracts2.Stream.Sink.Request.SendExampleHeaders,
                _ request: SvixContracts2.Stream.Sink.Request.SendExample
            ) async throws(Svix.Failure) -> JSON
            func forceRetry(streamId: String, sinkId: String, _ headers: SvixContracts2.Stream.Sink.Request.ForceRetryHeaders) async throws(Svix.Failure)
            func skip(
                streamId: String,
                sinkId: String,
                _ query: SvixContracts2.Stream.Sink.Request.SkipQuery,
                _ headers: SvixContracts2.Stream.Sink.Request.SkipHeaders,
                _ request: SvixContracts2.Stream.Sink.Request.Skip
            ) async throws(Svix.Failure)
        }
    }
}

extension SvixContracts2.Stream.Sink: HTTP.Interface {}

extension SvixContracts2.Stream.Sink.GetStreamIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/stream/event-type/{}")
        "api/v1/stream"
        \.streamId
        "sink"
        HTTP.Query.form(SvixContracts2.Stream.Sink.Request.GetStreamIdQuery.self)
    }
}

extension SvixContracts2.Stream.Sink.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/stream"
        \.streamId
        "sink"
        HTTP.Header.record(SvixContracts2.Stream.Sink.Request.CreateHeaders.self)
        HTTP.Body.json(SvixContracts2.Stream.Sink.Request.Create.self)
    }
}

extension SvixContracts2.Stream.Sink.GetStreamIdSinkId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/stream"
        \.streamId
        "sink"
        \.sinkId
    }
}

extension SvixContracts2.Stream.Sink.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/stream"
        \.streamId
        "sink"
        \.sinkId
        HTTP.Body.json(SvixContracts2.Stream.Sink.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.JSON<Svix.StreamSinkOut.Codec>>, Svix.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.JSON(Svix.StreamSinkOut.coder)), or: Svix.Failure.refusal)
    }
}

extension SvixContracts2.Stream.Sink.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/stream"
        \.streamId
        "sink"
        \.sinkId
        HTTP.Body.json(SvixContracts2.Stream.Sink.Request.Update.self)
    }
}

extension SvixContracts2.Stream.Sink.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/stream"
        \.streamId
        "sink"
        \.sinkId
    }
}

extension SvixContracts2.Stream.Sink.SendExample: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/stream"
        \.streamId
        "sink"
        \.sinkId
        "send-example"
        HTTP.Header.record(SvixContracts2.Stream.Sink.Request.SendExampleHeaders.self)
        HTTP.Body.json(SvixContracts2.Stream.Sink.Request.SendExample.self)
    }
}

extension SvixContracts2.Stream.Sink.ForceRetry: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/stream"
        \.streamId
        "sink"
        \.sinkId
        "force-retry"
        HTTP.Header.record(SvixContracts2.Stream.Sink.Request.ForceRetryHeaders.self)
    }
}

extension SvixContracts2.Stream.Sink.Skip: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/stream"
        \.streamId
        "sink"
        \.sinkId
        "skip"
        HTTP.Query.form(SvixContracts2.Stream.Sink.Request.SkipQuery.self)
        HTTP.Header.record(SvixContracts2.Stream.Sink.Request.SkipHeaders.self)
        HTTP.Body.json(SvixContracts2.Stream.Sink.Request.Skip.self)
    }
}

extension SvixContracts2.Stream.Sink {
    public enum Request {}
}

extension SvixContracts2.Stream.Sink.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetStreamIdQuery: Hashable, Sendable, Form.Coded {
        public var limit: UInt64?
        public var iterator: String?
        public var order: SvixContracts2.Stream.Sink.Request.GetStreamIdQuery.Order?

        public init(limit: UInt64? = nil, iterator: String? = nil, order: SvixContracts2.Stream.Sink.Request.GetStreamIdQuery.Order? = nil) {
            self.limit = limit
            self.iterator = iterator
            self.order = order
        }
    }
}

extension SvixContracts2.Stream.Sink.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts2.Stream.Sink.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: SvixContracts2.Stream.Sink.Request.Create.TypeValue
        public var uid: String?
        public var status: SvixContracts2.Stream.Sink.Request.Create.Status?
        @Named("batchSize")
        public var batchSize: Int64?
        @Named("maxWaitSecs")
        public var maxWaitSecs: Int64?
        @Named("eventTypes")
        public var eventTypes: [String]?
        public var channels: [String]?
        public var metadata: [String: String]?
        public var config: SvixContracts2.Stream.Sink.Request.Create.Config?

        public init(
            type: SvixContracts2.Stream.Sink.Request.Create.TypeValue,
            uid: String? = nil,
            status: SvixContracts2.Stream.Sink.Request.Create.Status? = nil,
            batchSize: Int64? = nil,
            maxWaitSecs: Int64? = nil,
            eventTypes: [String]? = nil,
            channels: [String]? = nil,
            metadata: [String: String]? = nil,
            config: SvixContracts2.Stream.Sink.Request.Create.Config? = nil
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

extension SvixContracts2.Stream.Sink.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var type: SvixContracts2.Stream.Sink.Request.Replace.TypeValue
        public var uid: String?
        public var status: SvixContracts2.Stream.Sink.Request.Replace.Status?
        @Named("batchSize")
        public var batchSize: Int64?
        @Named("maxWaitSecs")
        public var maxWaitSecs: Int64?
        @Named("eventTypes")
        public var eventTypes: [String]?
        public var channels: [String]?
        public var metadata: [String: String]?
        public var config: SvixContracts2.Stream.Sink.Request.Replace.Config?

        public init(
            type: SvixContracts2.Stream.Sink.Request.Replace.TypeValue,
            uid: String? = nil,
            status: SvixContracts2.Stream.Sink.Request.Replace.Status? = nil,
            batchSize: Int64? = nil,
            maxWaitSecs: Int64? = nil,
            eventTypes: [String]? = nil,
            channels: [String]? = nil,
            metadata: [String: String]? = nil,
            config: SvixContracts2.Stream.Sink.Request.Replace.Config? = nil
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

extension SvixContracts2.Stream.Sink.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var type: SvixContracts2.Stream.Sink.Request.Update.TypeValue
        public var uid: String?
        public var status: SvixContracts2.Stream.Sink.Request.Update.Status?
        @Named("batchSize")
        public var batchSize: Int64?
        @Named("maxWaitSecs")
        public var maxWaitSecs: Int64?
        @Named("eventTypes")
        public var eventTypes: [String]?
        public var channels: [String]?
        public var metadata: [String: String]?
        public var config: SvixContracts2.Stream.Sink.Request.Update.Config?

        public init(
            type: SvixContracts2.Stream.Sink.Request.Update.TypeValue,
            uid: String? = nil,
            status: SvixContracts2.Stream.Sink.Request.Update.Status? = nil,
            batchSize: Int64? = nil,
            maxWaitSecs: Int64? = nil,
            eventTypes: [String]? = nil,
            channels: [String]? = nil,
            metadata: [String: String]? = nil,
            config: SvixContracts2.Stream.Sink.Request.Update.Config? = nil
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

extension SvixContracts2.Stream.Sink.Request {
    public struct SendExampleHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts2.Stream.Sink.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendExample: Hashable, Sendable, JSON.Coded {
        public var events: [Svix.EventIn]

        public init(events: [Svix.EventIn]) {
            self.events = events
        }
    }
}

extension SvixContracts2.Stream.Sink.Request {
    public struct ForceRetryHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts2.Stream.Sink.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SkipQuery: Hashable, Sendable, Form.Coded {
        public var iterator: String?

        public init(iterator: String? = nil) {
            self.iterator = iterator
        }
    }
}

extension SvixContracts2.Stream.Sink.Request {
    public struct SkipHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts2.Stream.Sink.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Skip: Hashable, Sendable, JSON.Coded {
        public var iterator: String?

        public init(iterator: String? = nil) {
            self.iterator = iterator
        }
    }
}

extension SvixContracts2.Stream.Sink.Request.GetStreamIdQuery.Order {
    public var description: String { rawValue }
}

extension SvixContracts2.Stream.Sink.Request.GetStreamIdQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ascending
        case descending
    }
}

extension SvixContracts2.Stream.Sink.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts2.Stream.Sink.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts2.Stream.Sink.Request.Create.Status {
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

extension SvixContracts2.Stream.Sink.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "poller": .poller
            case "azureBlobStorage": .azureBlobStorage
            case "otelTracing": .otelTracing
            case "http": .http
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
        case .poller: "poller"
        case .azureBlobStorage: "azureBlobStorage"
        case .otelTracing: "otelTracing"
        case .http: "http"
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

extension SvixContracts2.Stream.Sink.Request.Create.Config {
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
                if json.isObject && Svix.has(json, ["url"]) { return .sinkHttpConfigIn(try Svix.SinkHttpConfigIn.coder.parse(json: json)) }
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
                case .sinkHttpConfigIn(let value): try Svix.SinkHttpConfigIn.coder.json(value)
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

extension SvixContracts2.Stream.Sink.Request.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension SvixContracts2.Stream.Sink.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case poller
        case azureBlobStorage
        case otelTracing
        case http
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

extension SvixContracts2.Stream.Sink.Request.Create {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case azureBlobStorageConfigIn(Svix.AzureBlobStorageConfigIn)
        indirect case otelTracingConfigIn(Svix.OtelTracingConfigIn)
        indirect case sinkHttpConfigIn(Svix.SinkHttpConfigIn)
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

extension SvixContracts2.Stream.Sink.Request.Replace.Status {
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

extension SvixContracts2.Stream.Sink.Request.Replace.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "poller": .poller
            case "azureBlobStorage": .azureBlobStorage
            case "otelTracing": .otelTracing
            case "http": .http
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
        case .poller: "poller"
        case .azureBlobStorage: "azureBlobStorage"
        case .otelTracing: "otelTracing"
        case .http: "http"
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

extension SvixContracts2.Stream.Sink.Request.Replace.Config {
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
                if json.isObject && Svix.has(json, ["url"]) { return .sinkHttpConfigIn(try Svix.SinkHttpConfigIn.coder.parse(json: json)) }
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
                case .sinkHttpConfigIn(let value): try Svix.SinkHttpConfigIn.coder.json(value)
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

extension SvixContracts2.Stream.Sink.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension SvixContracts2.Stream.Sink.Request.Replace {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case poller
        case azureBlobStorage
        case otelTracing
        case http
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

extension SvixContracts2.Stream.Sink.Request.Replace {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case azureBlobStorageConfigIn(Svix.AzureBlobStorageConfigIn)
        indirect case otelTracingConfigIn(Svix.OtelTracingConfigIn)
        indirect case sinkHttpConfigIn(Svix.SinkHttpConfigIn)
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

extension SvixContracts2.Stream.Sink.Request.Update.Status {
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

extension SvixContracts2.Stream.Sink.Request.Update.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "poller": .poller
            case "azureBlobStorage": .azureBlobStorage
            case "otelTracing": .otelTracing
            case "http": .http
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
        case .poller: "poller"
        case .azureBlobStorage: "azureBlobStorage"
        case .otelTracing: "otelTracing"
        case .http: "http"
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

extension SvixContracts2.Stream.Sink.Request.Update.Config {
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

extension SvixContracts2.Stream.Sink.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension SvixContracts2.Stream.Sink.Request.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case poller
        case azureBlobStorage
        case otelTracing
        case http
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

extension SvixContracts2.Stream.Sink.Request.Update {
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

extension SvixContracts2.Stream.Sink.Request.SendExampleHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts2.Stream.Sink.Request.SendExampleHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts2.Stream.Sink.Request.ForceRetryHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts2.Stream.Sink.Request.ForceRetryHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension SvixContracts2.Stream.Sink.Request.SkipHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension SvixContracts2.Stream.Sink.Request.SkipHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
