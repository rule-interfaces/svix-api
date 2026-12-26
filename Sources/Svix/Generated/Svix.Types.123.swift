public import JSON
public import JSON_Macros

extension Svix {
    public enum StreamTransformationSimulateV2Out: Hashable, Sendable, JSON.Coded {
        indirect case object(Svix.StreamTransformationSimulateV2Out.Object)
        indirect case objectValue(Svix.StreamTransformationSimulateV2Out.ObjectValue)
        indirect case objectValueValue(Svix.StreamTransformationSimulateV2Out.ObjectValueValue)
        indirect case objectValueValueValue(Svix.StreamTransformationSimulateV2Out.ObjectValueValueValue)
        indirect case objectValueValueValueValue(Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValue)
        indirect case objectValueValueValueValueValue(Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValue)
        indirect case objectValueValueValueValueValueValue(Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValue)
        indirect case objectValueValueValueValueValueValueValue(Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValueValue)
        indirect case objectValueValueValueValueValueValueValueValue(Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValueValueValue)
        indirect case objectValueValueValueValueValueValueValueValueValue(Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValueValueValueValue)
        indirect case objectValueValueValueValueValueValueValueValueValueValue(Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValueValueValueValueValue)
        indirect case objectValueValueValueValueValueValueValueValueValueValueValue(Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValueValueValueValueValueValue)
        indirect case objectValueValueValueValueValueValueValueValueValueValueValueValue(Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValueValueValueValueValueValueValue)
        indirect case objectValueValueValueValueValueValueValueValueValueValueValueValueValue(
            Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValue
        )
        indirect case objectValueValueValueValueValueValueValueValueValueValueValueValueValueValue(
            Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValue
        )
        indirect case objectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue(
            Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue
        )
        indirect case objectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue(
            Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue
        )
        case other(JSON)
        public static var coder: Svix.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("http") { return .object(try Svix.StreamTransformationSimulateV2Out.Object.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("otelTracing") { return .objectValue(try Svix.StreamTransformationSimulateV2Out.ObjectValue.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("amazonS3") { return .objectValueValue(try Svix.StreamTransformationSimulateV2Out.ObjectValueValue.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("azureBlobStorage") {
                        return .objectValueValueValue(try Svix.StreamTransformationSimulateV2Out.ObjectValueValueValue.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("googleCloudStorage") {
                        return .objectValueValueValueValue(try Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValue.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("googleCloudPubSub") {
                        return .objectValueValueValueValueValue(try Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValue.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("eventBridge") {
                        return .objectValueValueValueValueValueValue(try Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValue.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("rabbitMq") {
                        return .objectValueValueValueValueValueValueValue(try Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValueValue.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("sns") {
                        return .objectValueValueValueValueValueValueValueValue(try Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValueValueValue.coder.parse(json: json))
                    }
                    if json.isObject && json["type"] == .string("sqs") {
                        return .objectValueValueValueValueValueValueValueValueValue(
                            try Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValueValueValueValue.coder.parse(json: json)
                        )
                    }
                    if json.isObject && json["type"] == .string("bigQuery") {
                        return .objectValueValueValueValueValueValueValueValueValueValue(
                            try Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValueValueValueValueValue.coder.parse(json: json)
                        )
                    }
                    if json.isObject && json["type"] == .string("clickhouse") {
                        return .objectValueValueValueValueValueValueValueValueValueValueValue(
                            try Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValueValueValueValueValueValue.coder.parse(json: json)
                        )
                    }
                    if json.isObject && json["type"] == .string("postgres") {
                        return .objectValueValueValueValueValueValueValueValueValueValueValueValue(
                            try Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValueValueValueValueValueValueValue.coder.parse(json: json)
                        )
                    }
                    if json.isObject && json["type"] == .string("elasticSearch") {
                        return .objectValueValueValueValueValueValueValueValueValueValueValueValueValue(
                            try Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValue.coder.parse(json: json)
                        )
                    }
                    if json.isObject && json["type"] == .string("postHog") {
                        return .objectValueValueValueValueValueValueValueValueValueValueValueValueValueValue(
                            try Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValue.coder.parse(json: json)
                        )
                    }
                    if json.isObject && json["type"] == .string("segment") {
                        return .objectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue(
                            try Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue.coder.parse(json: json)
                        )
                    }
                    if json.isObject && json["type"] == .string("azureServiceBus") {
                        return .objectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue(
                            try Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue.coder.parse(json: json)
                        )
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .object(let value): try Svix.StreamTransformationSimulateV2Out.Object.coder.json(value)
                    case .objectValue(let value): try Svix.StreamTransformationSimulateV2Out.ObjectValue.coder.json(value)
                    case .objectValueValue(let value): try Svix.StreamTransformationSimulateV2Out.ObjectValueValue.coder.json(value)
                    case .objectValueValueValue(let value): try Svix.StreamTransformationSimulateV2Out.ObjectValueValueValue.coder.json(value)
                    case .objectValueValueValueValue(let value): try Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValue.coder.json(value)
                    case .objectValueValueValueValueValue(let value): try Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValue.coder.json(value)
                    case .objectValueValueValueValueValueValue(let value): try Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValue.coder.json(value)
                    case .objectValueValueValueValueValueValueValue(let value): try Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValueValue.coder.json(value)
                    case .objectValueValueValueValueValueValueValueValue(let value): try Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValueValueValue.coder.json(value)

                    case .objectValueValueValueValueValueValueValueValueValue(let value):
                        try Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValueValueValueValue.coder.json(value)

                    case .objectValueValueValueValueValueValueValueValueValueValue(let value):
                        try Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValueValueValueValueValue.coder.json(value)

                    case .objectValueValueValueValueValueValueValueValueValueValueValue(let value):
                        try Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValueValueValueValueValueValue.coder.json(value)

                    case .objectValueValueValueValueValueValueValueValueValueValueValueValue(let value):
                        try Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValueValueValueValueValueValueValue.coder.json(value)

                    case .objectValueValueValueValueValueValueValueValueValueValueValueValueValue(let value):
                        try Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValue.coder.json(value)

                    case .objectValueValueValueValueValueValueValueValueValueValueValueValueValueValue(let value):
                        try Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValue.coder.json(value)

                    case .objectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue(let value):
                        try Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue.coder.json(value)

                    case .objectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue(let value):
                        try Svix.StreamTransformationSimulateV2Out.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue.coder.json(value)

                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var data: Svix.HttpSimulateOut

        public init(type: String, data: Svix.HttpSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValue: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var data: Svix.OtelSimulateOut

        public init(type: String, data: Svix.OtelSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValue: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var data: Svix.ObjectStorageSimulateOut

        public init(type: String, data: Svix.ObjectStorageSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValue: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var data: Svix.ObjectStorageSimulateOut

        public init(type: String, data: Svix.ObjectStorageSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var data: Svix.ObjectStorageSimulateOut

        public init(type: String, data: Svix.ObjectStorageSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var data: Svix.QueuePayloadsSimulateOut

        public init(type: String, data: Svix.QueuePayloadsSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var data: Svix.QueuePayloadsSimulateOut

        public init(type: String, data: Svix.QueuePayloadsSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var data: Svix.QueuePayloadsSimulateOut

        public init(type: String, data: Svix.QueuePayloadsSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var data: Svix.SnsSimulateOut

        public init(type: String, data: Svix.SnsSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var data: Svix.SqsSimulateOut

        public init(type: String, data: Svix.SqsSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var data: Svix.RowsSimulateOut

        public init(type: String, data: Svix.RowsSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var data: Svix.RowsSimulateOut

        public init(type: String, data: Svix.RowsSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValueValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var data: Svix.RowsSimulateOut

        public init(type: String, data: Svix.RowsSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValueValueValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var data: Svix.ElasticSearchSimulateOut

        public init(type: String, data: Svix.ElasticSearchSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var data: Svix.PostHogSimulateOut

        public init(type: String, data: Svix.PostHogSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var data: Svix.SegmentSimulateOut

        public init(type: String, data: Svix.SegmentSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}

extension Svix.StreamTransformationSimulateV2Out {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var data: Svix.AzureServiceBusSimulateOut

        public init(type: String, data: Svix.AzureServiceBusSimulateOut) {
            self.type = type
            self.data = data
        }
    }
}
