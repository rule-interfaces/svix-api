import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Svix_Types

extension SvixContracts1.App.Autoconfig {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Destination: Destination.Interface, Sendable {
        public protocol Interface {
            func replace(appId: String, autoconfigId: String, _ request: SvixContracts1.App.Autoconfig.Destination.Request.Replace) async throws(Svix.Failure) -> Svix.DestinationOut
        }
    }
}

extension SvixContracts1.App.Autoconfig.Destination: HTTP.Interface {}

extension SvixContracts1.App.Autoconfig.Destination.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/app"
        \.appId
        "autoconfig"
        \.autoconfigId
        "destination"
        HTTP.Body.json(SvixContracts1.App.Autoconfig.Destination.Request.Replace.self)
    }
}

extension SvixContracts1.App.Autoconfig.Destination {
    public enum Request {}
}

extension SvixContracts1.App.Autoconfig.Destination.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var type: SvixContracts1.App.Autoconfig.Destination.Request.Replace.TypeValue
        public var uid: String?
        public var status: SvixContracts1.App.Autoconfig.Destination.Request.Replace.Status?
        @Named("batchSize")
        public var batchSize: Int64?
        @Named("maxWaitSecs")
        public var maxWaitSecs: Int64?
        @Named("eventTypes")
        public var eventTypes: [String]?
        public var channels: [String]?
        public var metadata: [String: String]?
        public var config: SvixContracts1.App.Autoconfig.Destination.Request.Replace.Config?

        public init(
            type: SvixContracts1.App.Autoconfig.Destination.Request.Replace.TypeValue,
            uid: String? = nil,
            status: SvixContracts1.App.Autoconfig.Destination.Request.Replace.Status? = nil,
            batchSize: Int64? = nil,
            maxWaitSecs: Int64? = nil,
            eventTypes: [String]? = nil,
            channels: [String]? = nil,
            metadata: [String: String]? = nil,
            config: SvixContracts1.App.Autoconfig.Destination.Request.Replace.Config? = nil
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

extension SvixContracts1.App.Autoconfig.Destination.Request.Replace.Status {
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

extension SvixContracts1.App.Autoconfig.Destination.Request.Replace.TypeValue {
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

extension SvixContracts1.App.Autoconfig.Destination.Request.Replace.Config {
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

extension SvixContracts1.App.Autoconfig.Destination.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension SvixContracts1.App.Autoconfig.Destination.Request.Replace {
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

extension SvixContracts1.App.Autoconfig.Destination.Request.Replace {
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
