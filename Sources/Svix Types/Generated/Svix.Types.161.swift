public import JSON
public import JSON_Macros

extension Svix {
    public enum StreamTransformationSimulateV2Out: Hashable, Sendable, JSON.Coded {
        indirect case http(Svix.StreamTransformationSimulateV2Out.Http)
        indirect case otelTracing(Svix.StreamTransformationSimulateV2Out.OtelTracing)
        indirect case amazonS3(Svix.StreamTransformationSimulateV2Out.AmazonS3)
        indirect case azureBlobStorage(Svix.StreamTransformationSimulateV2Out.AzureBlobStorage)
        indirect case googleCloudStorage(Svix.StreamTransformationSimulateV2Out.GoogleCloudStorage)
        indirect case googleCloudPubSub(Svix.StreamTransformationSimulateV2Out.GoogleCloudPubSub)
        indirect case eventBridge(Svix.StreamTransformationSimulateV2Out.EventBridge)
        indirect case rabbitMq(Svix.StreamTransformationSimulateV2Out.RabbitMq)
        indirect case sns(Svix.StreamTransformationSimulateV2Out.Sns)
        indirect case sqs(Svix.StreamTransformationSimulateV2Out.Sqs)
        indirect case bigQuery(Svix.StreamTransformationSimulateV2Out.BigQuery)
        indirect case clickhouse(Svix.StreamTransformationSimulateV2Out.Clickhouse)
        indirect case postgres(Svix.StreamTransformationSimulateV2Out.Postgres)
        indirect case elasticSearch(Svix.StreamTransformationSimulateV2Out.ElasticSearch)
        indirect case postHog(Svix.StreamTransformationSimulateV2Out.PostHog)
        indirect case segment(Svix.StreamTransformationSimulateV2Out.Segment)
        indirect case azureServiceBus(Svix.StreamTransformationSimulateV2Out.AzureServiceBus)
        case other(JSON)
    }
}

extension Svix.StreamTransformationSimulateV2Out.Http.TypeValue {
    public var description: String { rawValue }
}

extension Svix.StreamTransformationSimulateV2Out.Http {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case http
    }
}

extension Svix.StreamTransformationSimulateV2Out.OtelTracing.TypeValue {
    public var description: String { rawValue }
}

extension Svix.StreamTransformationSimulateV2Out.OtelTracing {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case otelTracing
    }
}

extension Svix.StreamTransformationSimulateV2Out.AmazonS3.TypeValue {
    public var description: String { rawValue }
}

extension Svix.StreamTransformationSimulateV2Out.AmazonS3 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case amazonS3
    }
}

extension Svix.StreamTransformationSimulateV2Out.AzureBlobStorage.TypeValue {
    public var description: String { rawValue }
}

extension Svix.StreamTransformationSimulateV2Out.AzureBlobStorage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case azureBlobStorage
    }
}

extension Svix.StreamTransformationSimulateV2Out.GoogleCloudStorage.TypeValue {
    public var description: String { rawValue }
}

extension Svix.StreamTransformationSimulateV2Out.GoogleCloudStorage {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleCloudStorage
    }
}

extension Svix.StreamTransformationSimulateV2Out.GoogleCloudPubSub.TypeValue {
    public var description: String { rawValue }
}

extension Svix.StreamTransformationSimulateV2Out.GoogleCloudPubSub {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleCloudPubSub
    }
}

extension Svix.StreamTransformationSimulateV2Out.EventBridge.TypeValue {
    public var description: String { rawValue }
}

extension Svix.StreamTransformationSimulateV2Out.EventBridge {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eventBridge
    }
}

extension Svix.StreamTransformationSimulateV2Out.RabbitMq.TypeValue {
    public var description: String { rawValue }
}

extension Svix.StreamTransformationSimulateV2Out.RabbitMq {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rabbitMq
    }
}

extension Svix.StreamTransformationSimulateV2Out.Sns.TypeValue {
    public var description: String { rawValue }
}

extension Svix.StreamTransformationSimulateV2Out.Sns {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sns
    }
}

extension Svix.StreamTransformationSimulateV2Out.Sqs.TypeValue {
    public var description: String { rawValue }
}

extension Svix.StreamTransformationSimulateV2Out.Sqs {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sqs
    }
}

extension Svix.StreamTransformationSimulateV2Out.BigQuery.TypeValue {
    public var description: String { rawValue }
}

extension Svix.StreamTransformationSimulateV2Out.BigQuery {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bigQuery
    }
}

extension Svix.StreamTransformationSimulateV2Out.Clickhouse.TypeValue {
    public var description: String { rawValue }
}

extension Svix.StreamTransformationSimulateV2Out.Clickhouse {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clickhouse
    }
}

extension Svix.StreamTransformationSimulateV2Out.Postgres.TypeValue {
    public var description: String { rawValue }
}

extension Svix.StreamTransformationSimulateV2Out.Postgres {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postgres
    }
}

extension Svix.StreamTransformationSimulateV2Out.ElasticSearch.TypeValue {
    public var description: String { rawValue }
}

extension Svix.StreamTransformationSimulateV2Out.ElasticSearch {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case elasticSearch
    }
}

extension Svix.StreamTransformationSimulateV2Out.PostHog.TypeValue {
    public var description: String { rawValue }
}

extension Svix.StreamTransformationSimulateV2Out.PostHog {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case postHog
    }
}

extension Svix.StreamTransformationSimulateV2Out.Segment.TypeValue {
    public var description: String { rawValue }
}

extension Svix.StreamTransformationSimulateV2Out.Segment {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case segment
    }
}

extension Svix.StreamTransformationSimulateV2Out.AzureServiceBus.TypeValue {
    public var description: String { rawValue }
}

extension Svix.StreamTransformationSimulateV2Out.AzureServiceBus {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case azureServiceBus
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    public static var coder: Svix.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("http") { return .http(try Svix.StreamTransformationSimulateV2Out.Http.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("otelTracing") { return .otelTracing(try Svix.StreamTransformationSimulateV2Out.OtelTracing.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("amazonS3") { return .amazonS3(try Svix.StreamTransformationSimulateV2Out.AmazonS3.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("azureBlobStorage") { return .azureBlobStorage(try Svix.StreamTransformationSimulateV2Out.AzureBlobStorage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("googleCloudStorage") { return .googleCloudStorage(try Svix.StreamTransformationSimulateV2Out.GoogleCloudStorage.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("googleCloudPubSub") { return .googleCloudPubSub(try Svix.StreamTransformationSimulateV2Out.GoogleCloudPubSub.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("eventBridge") { return .eventBridge(try Svix.StreamTransformationSimulateV2Out.EventBridge.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("rabbitMq") { return .rabbitMq(try Svix.StreamTransformationSimulateV2Out.RabbitMq.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sns") { return .sns(try Svix.StreamTransformationSimulateV2Out.Sns.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sqs") { return .sqs(try Svix.StreamTransformationSimulateV2Out.Sqs.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("bigQuery") { return .bigQuery(try Svix.StreamTransformationSimulateV2Out.BigQuery.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("clickhouse") { return .clickhouse(try Svix.StreamTransformationSimulateV2Out.Clickhouse.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("postgres") { return .postgres(try Svix.StreamTransformationSimulateV2Out.Postgres.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("elasticSearch") { return .elasticSearch(try Svix.StreamTransformationSimulateV2Out.ElasticSearch.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("postHog") { return .postHog(try Svix.StreamTransformationSimulateV2Out.PostHog.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("segment") { return .segment(try Svix.StreamTransformationSimulateV2Out.Segment.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("azureServiceBus") { return .azureServiceBus(try Svix.StreamTransformationSimulateV2Out.AzureServiceBus.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .http(let value): try Svix.StreamTransformationSimulateV2Out.Http.coder.json(value)
                case .otelTracing(let value): try Svix.StreamTransformationSimulateV2Out.OtelTracing.coder.json(value)
                case .amazonS3(let value): try Svix.StreamTransformationSimulateV2Out.AmazonS3.coder.json(value)
                case .azureBlobStorage(let value): try Svix.StreamTransformationSimulateV2Out.AzureBlobStorage.coder.json(value)
                case .googleCloudStorage(let value): try Svix.StreamTransformationSimulateV2Out.GoogleCloudStorage.coder.json(value)
                case .googleCloudPubSub(let value): try Svix.StreamTransformationSimulateV2Out.GoogleCloudPubSub.coder.json(value)
                case .eventBridge(let value): try Svix.StreamTransformationSimulateV2Out.EventBridge.coder.json(value)
                case .rabbitMq(let value): try Svix.StreamTransformationSimulateV2Out.RabbitMq.coder.json(value)
                case .sns(let value): try Svix.StreamTransformationSimulateV2Out.Sns.coder.json(value)
                case .sqs(let value): try Svix.StreamTransformationSimulateV2Out.Sqs.coder.json(value)
                case .bigQuery(let value): try Svix.StreamTransformationSimulateV2Out.BigQuery.coder.json(value)
                case .clickhouse(let value): try Svix.StreamTransformationSimulateV2Out.Clickhouse.coder.json(value)
                case .postgres(let value): try Svix.StreamTransformationSimulateV2Out.Postgres.coder.json(value)
                case .elasticSearch(let value): try Svix.StreamTransformationSimulateV2Out.ElasticSearch.coder.json(value)
                case .postHog(let value): try Svix.StreamTransformationSimulateV2Out.PostHog.coder.json(value)
                case .segment(let value): try Svix.StreamTransformationSimulateV2Out.Segment.coder.json(value)
                case .azureServiceBus(let value): try Svix.StreamTransformationSimulateV2Out.AzureServiceBus.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Http: Hashable, Sendable, JSON.Coded {
        public let type: Svix.StreamTransformationSimulateV2Out.Http.TypeValue
        public var data: Svix.HttpSimulateOut

        public init(data: Svix.HttpSimulateOut) {
            self.data = data
            self.type = .http
        }

        private init(type: Svix.StreamTransformationSimulateV2Out.Http.TypeValue, data: Svix.HttpSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OtelTracing: Hashable, Sendable, JSON.Coded {
        public let type: Svix.StreamTransformationSimulateV2Out.OtelTracing.TypeValue
        public var data: Svix.OtelSimulateOut

        public init(data: Svix.OtelSimulateOut) {
            self.data = data
            self.type = .otelTracing
        }

        private init(type: Svix.StreamTransformationSimulateV2Out.OtelTracing.TypeValue, data: Svix.OtelSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmazonS3: Hashable, Sendable, JSON.Coded {
        public let type: Svix.StreamTransformationSimulateV2Out.AmazonS3.TypeValue
        public var data: Svix.ObjectStorageSimulateOut

        public init(data: Svix.ObjectStorageSimulateOut) {
            self.data = data
            self.type = .amazonS3
        }

        private init(type: Svix.StreamTransformationSimulateV2Out.AmazonS3.TypeValue, data: Svix.ObjectStorageSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureBlobStorage: Hashable, Sendable, JSON.Coded {
        public let type: Svix.StreamTransformationSimulateV2Out.AzureBlobStorage.TypeValue
        public var data: Svix.ObjectStorageSimulateOut

        public init(data: Svix.ObjectStorageSimulateOut) {
            self.data = data
            self.type = .azureBlobStorage
        }

        private init(type: Svix.StreamTransformationSimulateV2Out.AzureBlobStorage.TypeValue, data: Svix.ObjectStorageSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudStorage: Hashable, Sendable, JSON.Coded {
        public let type: Svix.StreamTransformationSimulateV2Out.GoogleCloudStorage.TypeValue
        public var data: Svix.ObjectStorageSimulateOut

        public init(data: Svix.ObjectStorageSimulateOut) {
            self.data = data
            self.type = .googleCloudStorage
        }

        private init(type: Svix.StreamTransformationSimulateV2Out.GoogleCloudStorage.TypeValue, data: Svix.ObjectStorageSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudPubSub: Hashable, Sendable, JSON.Coded {
        public let type: Svix.StreamTransformationSimulateV2Out.GoogleCloudPubSub.TypeValue
        public var data: Svix.QueuePayloadsSimulateOut

        public init(data: Svix.QueuePayloadsSimulateOut) {
            self.data = data
            self.type = .googleCloudPubSub
        }

        private init(type: Svix.StreamTransformationSimulateV2Out.GoogleCloudPubSub.TypeValue, data: Svix.QueuePayloadsSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventBridge: Hashable, Sendable, JSON.Coded {
        public let type: Svix.StreamTransformationSimulateV2Out.EventBridge.TypeValue
        public var data: Svix.QueuePayloadsSimulateOut

        public init(data: Svix.QueuePayloadsSimulateOut) {
            self.data = data
            self.type = .eventBridge
        }

        private init(type: Svix.StreamTransformationSimulateV2Out.EventBridge.TypeValue, data: Svix.QueuePayloadsSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RabbitMq: Hashable, Sendable, JSON.Coded {
        public let type: Svix.StreamTransformationSimulateV2Out.RabbitMq.TypeValue
        public var data: Svix.QueuePayloadsSimulateOut

        public init(data: Svix.QueuePayloadsSimulateOut) {
            self.data = data
            self.type = .rabbitMq
        }

        private init(type: Svix.StreamTransformationSimulateV2Out.RabbitMq.TypeValue, data: Svix.QueuePayloadsSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sns: Hashable, Sendable, JSON.Coded {
        public let type: Svix.StreamTransformationSimulateV2Out.Sns.TypeValue
        public var data: Svix.SnsSimulateOut

        public init(data: Svix.SnsSimulateOut) {
            self.data = data
            self.type = .sns
        }

        private init(type: Svix.StreamTransformationSimulateV2Out.Sns.TypeValue, data: Svix.SnsSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sqs: Hashable, Sendable, JSON.Coded {
        public let type: Svix.StreamTransformationSimulateV2Out.Sqs.TypeValue
        public var data: Svix.SqsSimulateOut

        public init(data: Svix.SqsSimulateOut) {
            self.data = data
            self.type = .sqs
        }

        private init(type: Svix.StreamTransformationSimulateV2Out.Sqs.TypeValue, data: Svix.SqsSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BigQuery: Hashable, Sendable, JSON.Coded {
        public let type: Svix.StreamTransformationSimulateV2Out.BigQuery.TypeValue
        public var data: Svix.RowsSimulateOut

        public init(data: Svix.RowsSimulateOut) {
            self.data = data
            self.type = .bigQuery
        }

        private init(type: Svix.StreamTransformationSimulateV2Out.BigQuery.TypeValue, data: Svix.RowsSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Clickhouse: Hashable, Sendable, JSON.Coded {
        public let type: Svix.StreamTransformationSimulateV2Out.Clickhouse.TypeValue
        public var data: Svix.RowsSimulateOut

        public init(data: Svix.RowsSimulateOut) {
            self.data = data
            self.type = .clickhouse
        }

        private init(type: Svix.StreamTransformationSimulateV2Out.Clickhouse.TypeValue, data: Svix.RowsSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Postgres: Hashable, Sendable, JSON.Coded {
        public let type: Svix.StreamTransformationSimulateV2Out.Postgres.TypeValue
        public var data: Svix.RowsSimulateOut

        public init(data: Svix.RowsSimulateOut) {
            self.data = data
            self.type = .postgres
        }

        private init(type: Svix.StreamTransformationSimulateV2Out.Postgres.TypeValue, data: Svix.RowsSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ElasticSearch: Hashable, Sendable, JSON.Coded {
        public let type: Svix.StreamTransformationSimulateV2Out.ElasticSearch.TypeValue
        public var data: Svix.ElasticSearchSimulateOut

        public init(data: Svix.ElasticSearchSimulateOut) {
            self.data = data
            self.type = .elasticSearch
        }

        private init(type: Svix.StreamTransformationSimulateV2Out.ElasticSearch.TypeValue, data: Svix.ElasticSearchSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostHog: Hashable, Sendable, JSON.Coded {
        public let type: Svix.StreamTransformationSimulateV2Out.PostHog.TypeValue
        public var data: Svix.PostHogSimulateOut

        public init(data: Svix.PostHogSimulateOut) {
            self.data = data
            self.type = .postHog
        }

        private init(type: Svix.StreamTransformationSimulateV2Out.PostHog.TypeValue, data: Svix.PostHogSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Segment: Hashable, Sendable, JSON.Coded {
        public let type: Svix.StreamTransformationSimulateV2Out.Segment.TypeValue
        public var data: Svix.SegmentSimulateOut

        public init(data: Svix.SegmentSimulateOut) {
            self.data = data
            self.type = .segment
        }

        private init(type: Svix.StreamTransformationSimulateV2Out.Segment.TypeValue, data: Svix.SegmentSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureServiceBus: Hashable, Sendable, JSON.Coded {
        public let type: Svix.StreamTransformationSimulateV2Out.AzureServiceBus.TypeValue
        public var data: Svix.AzureServiceBusSimulateOut

        public init(data: Svix.AzureServiceBusSimulateOut) {
            self.data = data
            self.type = .azureServiceBus
        }

        private init(type: Svix.StreamTransformationSimulateV2Out.AzureServiceBus.TypeValue, data: Svix.AzureServiceBusSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}
