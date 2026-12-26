public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamSinkOut: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: Svix.StreamSinkOut.Status
        @Named("currentIterator")
        public var currentIterator: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("batchSize")
        public var batchSize: Int32
        @Named("maxWaitSecs")
        public var maxWaitSecs: Int32
        public var metadata: [String: String]
        public var type: Svix.StreamSinkOut.TypeValue
        public var uid: String?
        @Named("failureReason")
        public var failureReason: String?
        @Named("eventTypes")
        public var eventTypes: [String]?
        public var channels: [String]?
        @Named("nextRetryAt")
        public var nextRetryAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var config: Svix.StreamSinkOut.Config?

        public init(
            id: String,
            status: Svix.StreamSinkOut.Status,
            currentIterator: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            batchSize: Int32,
            maxWaitSecs: Int32,
            metadata: [String: String],
            type: Svix.StreamSinkOut.TypeValue,
            uid: String? = nil,
            failureReason: String? = nil,
            eventTypes: [String]? = nil,
            channels: [String]? = nil,
            nextRetryAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            config: Svix.StreamSinkOut.Config? = nil
        ) {
            self.id = id
            self.status = status
            self.currentIterator = currentIterator
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.batchSize = batchSize
            self.maxWaitSecs = maxWaitSecs
            self.metadata = metadata
            self.type = type
            self.uid = uid
            self.failureReason = failureReason
            self.eventTypes = eventTypes
            self.channels = channels
            self.nextRetryAt = nextRetryAt
            self.config = config
        }
    }
}

extension Svix.StreamSinkOut.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "paused": .paused
            case "disabled": .disabled
            case "retrying": .retrying
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .paused: "paused"
        case .disabled: "disabled"
        case .retrying: "retrying"
        case .other(let value): value
        }
    }
}

extension Svix.StreamSinkOut.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "poller": .poller
            case "pollingEndpoint": .pollingEndpoint
            case "azureBlobStorage": .azureBlobStorage
            case "otelTracing": .otelTracing
            case "http": .http
            case "amazonS3": .amazonS3
            case "snowflake": .snowflake
            case "googleCloudStorage": .googleCloudStorage
            case "googleCloudPubSub": .googleCloudPubSub
            case "redshift": .redshift
            case "bigQuery": .bigQuery
            case "clickhouse": .clickhouse
            case "rabbitMq": .rabbitMq
            case "sqs": .sqs
            case "eventBridge": .eventBridge
            case "sns": .sns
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
        case .pollingEndpoint: "pollingEndpoint"
        case .azureBlobStorage: "azureBlobStorage"
        case .otelTracing: "otelTracing"
        case .http: "http"
        case .amazonS3: "amazonS3"
        case .snowflake: "snowflake"
        case .googleCloudStorage: "googleCloudStorage"
        case .googleCloudPubSub: "googleCloudPubSub"
        case .redshift: "redshift"
        case .bigQuery: "bigQuery"
        case .clickhouse: "clickhouse"
        case .rabbitMq: "rabbitMq"
        case .sqs: "sqs"
        case .eventBridge: "eventBridge"
        case .sns: "sns"
        case .postgres: "postgres"
        case .elasticSearch: "elasticSearch"
        case .postHog: "postHog"
        case .segment: "segment"
        case .azureServiceBus: "azureServiceBus"
        case .other(let value): value
        }
    }
}

extension Svix.StreamSinkOut.Config {
    public static var coder: Svix.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Svix.has(json, ["database", "tableName", "url", "username"]) { return .clickhouseConfigOut(try Svix.ClickhouseConfigOut.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["indexName", "operation", "refresh", "url"]) { return .elasticSearchConfigOut(try Svix.ElasticSearchConfigOut.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["datasetId", "projectId", "tableId"]) { return .bigQueryConfigOut(try Svix.BigQueryConfigOut.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["mandatory", "routingKey", "uri"]) { return .rabbitMqConfigOut(try Svix.RabbitMqConfigOut.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["detailType", "eventBusName", "region"]) { return .eventBridgeConfigOut(try Svix.EventBridgeConfigOut.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["account", "container"]) { return .azureBlobStorageConfigOut(try Svix.AzureBlobStorageConfigOut.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["headers", "url"]) {
                    do throws(JSON.Error) {
                        return .otelTracingConfigOut(try Svix.OtelTracingConfigOut.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Svix.has(json, ["headers", "url"]) { return .sinkHttpConfigOut(try Svix.SinkHttpConfigOut.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["bucket", "region"]) { return .s3ConfigOut(try Svix.S3ConfigOut.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["accountIdentifier", "userId"]) { return .snowflakeConfigOut(try Svix.SnowflakeConfigOut.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["projectId", "topicId"]) { return .googleCloudPubSubConfigOut(try Svix.GoogleCloudPubSubConfigOut.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["queueUrl", "region"]) { return .sqsConfigOut(try Svix.SqsConfigOut.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["region", "topicArn"]) { return .snsConfigOut(try Svix.SnsConfigOut.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["tableName", "url"]) { return .postgresConfigOut(try Svix.PostgresConfigOut.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["auth", "queueOrTopic"]) { return .azureServiceBusConfigOut(try Svix.AzureServiceBusConfigOut.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["bucket"]) { return .googleCloudStorageConfigOut(try Svix.GoogleCloudStorageConfigOut.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["region"]) { return .redshiftConfigOut(try Svix.RedshiftConfigOut.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["domain"]) { return .postHogConfigOut(try Svix.PostHogConfigOut.coder.parse(json: json)) }
                if json.isObject && Svix.has(json, ["host"]) { return .segmentSinkConfigOut(try Svix.SegmentSinkConfigOut.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .azureBlobStorageConfigOut(let value): try Svix.AzureBlobStorageConfigOut.coder.json(value)
                case .otelTracingConfigOut(let value): try Svix.OtelTracingConfigOut.coder.json(value)
                case .sinkHttpConfigOut(let value): try Svix.SinkHttpConfigOut.coder.json(value)
                case .s3ConfigOut(let value): try Svix.S3ConfigOut.coder.json(value)
                case .snowflakeConfigOut(let value): try Svix.SnowflakeConfigOut.coder.json(value)
                case .googleCloudStorageConfigOut(let value): try Svix.GoogleCloudStorageConfigOut.coder.json(value)
                case .googleCloudPubSubConfigOut(let value): try Svix.GoogleCloudPubSubConfigOut.coder.json(value)
                case .redshiftConfigOut(let value): try Svix.RedshiftConfigOut.coder.json(value)
                case .bigQueryConfigOut(let value): try Svix.BigQueryConfigOut.coder.json(value)
                case .clickhouseConfigOut(let value): try Svix.ClickhouseConfigOut.coder.json(value)
                case .rabbitMqConfigOut(let value): try Svix.RabbitMqConfigOut.coder.json(value)
                case .sqsConfigOut(let value): try Svix.SqsConfigOut.coder.json(value)
                case .eventBridgeConfigOut(let value): try Svix.EventBridgeConfigOut.coder.json(value)
                case .snsConfigOut(let value): try Svix.SnsConfigOut.coder.json(value)
                case .postgresConfigOut(let value): try Svix.PostgresConfigOut.coder.json(value)
                case .elasticSearchConfigOut(let value): try Svix.ElasticSearchConfigOut.coder.json(value)
                case .postHogConfigOut(let value): try Svix.PostHogConfigOut.coder.json(value)
                case .segmentSinkConfigOut(let value): try Svix.SegmentSinkConfigOut.coder.json(value)
                case .azureServiceBusConfigOut(let value): try Svix.AzureServiceBusConfigOut.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Svix.StreamSinkOut {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case paused
        case disabled
        case retrying
        case other(String)
    }
}

extension Svix.StreamSinkOut {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case poller
        case pollingEndpoint
        case azureBlobStorage
        case otelTracing
        case http
        case amazonS3
        case snowflake
        case googleCloudStorage
        case googleCloudPubSub
        case redshift
        case bigQuery
        case clickhouse
        case rabbitMq
        case sqs
        case eventBridge
        case sns
        case postgres
        case elasticSearch
        case postHog
        case segment
        case azureServiceBus
        case other(String)
    }
}

extension Svix.StreamSinkOut {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case azureBlobStorageConfigOut(Svix.AzureBlobStorageConfigOut)
        indirect case otelTracingConfigOut(Svix.OtelTracingConfigOut)
        indirect case sinkHttpConfigOut(Svix.SinkHttpConfigOut)
        indirect case s3ConfigOut(Svix.S3ConfigOut)
        indirect case snowflakeConfigOut(Svix.SnowflakeConfigOut)
        indirect case googleCloudStorageConfigOut(Svix.GoogleCloudStorageConfigOut)
        indirect case googleCloudPubSubConfigOut(Svix.GoogleCloudPubSubConfigOut)
        indirect case redshiftConfigOut(Svix.RedshiftConfigOut)
        indirect case bigQueryConfigOut(Svix.BigQueryConfigOut)
        indirect case clickhouseConfigOut(Svix.ClickhouseConfigOut)
        indirect case rabbitMqConfigOut(Svix.RabbitMqConfigOut)
        indirect case sqsConfigOut(Svix.SqsConfigOut)
        indirect case eventBridgeConfigOut(Svix.EventBridgeConfigOut)
        indirect case snsConfigOut(Svix.SnsConfigOut)
        indirect case postgresConfigOut(Svix.PostgresConfigOut)
        indirect case elasticSearchConfigOut(Svix.ElasticSearchConfigOut)
        indirect case postHogConfigOut(Svix.PostHogConfigOut)
        indirect case segmentSinkConfigOut(Svix.SegmentSinkConfigOut)
        indirect case azureServiceBusConfigOut(Svix.AzureServiceBusConfigOut)
        case other(JSON)
    }
}
