public import JSON
public import JSON_Macros

extension Svix {
    public enum ConnectorOptions: Hashable, Sendable, JSON.Coded {
        indirect case object(Svix.ConnectorOptions.Object)
        indirect case objectValue(Svix.ConnectorOptions.ObjectValue)
        indirect case objectValueValue(Svix.ConnectorOptions.ObjectValueValue)
        indirect case objectValueValueValue(Svix.ConnectorOptions.ObjectValueValueValue)
        indirect case objectValueValueValueValue(Svix.ConnectorOptions.ObjectValueValueValueValue)
        indirect case objectValueValueValueValueValue(Svix.ConnectorOptions.ObjectValueValueValueValueValue)
        indirect case objectValueValueValueValueValueValue(Svix.ConnectorOptions.ObjectValueValueValueValueValueValue)
        indirect case objectValueValueValueValueValueValueValue(Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValue)
        indirect case objectValueValueValueValueValueValueValueValue(Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValue)
        indirect case objectValueValueValueValueValueValueValueValueValue(Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValue)
        indirect case objectValueValueValueValueValueValueValueValueValueValue(Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValue)
        indirect case objectValueValueValueValueValueValueValueValueValueValueValue(Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValueValue)
        indirect case objectValueValueValueValueValueValueValueValueValueValueValueValue(Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValueValueValue)
        indirect case objectValueValueValueValueValueValueValueValueValueValueValueValueValue(Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValue)
        indirect case objectValueValueValueValueValueValueValueValueValueValueValueValueValueValue(Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValue)
        indirect case objectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue(
            Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue
        )
        indirect case objectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue(
            Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue
        )
        indirect case objectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue(
            Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue
        )
        indirect case objectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue(
            Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue
        )
        indirect case objectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue(
            Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue
        )
        indirect case objectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue(
            Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue
        )
        case other(JSON)
        public static var coder: Svix.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["kind"] == .string("Custom") { return .object(try Svix.ConnectorOptions.Object.coder.parse(json: json)) }
                    if json.isObject && json["kind"] == .string("AgenticCommerceProtocol") { return .objectValue(try Svix.ConnectorOptions.ObjectValue.coder.parse(json: json)) }
                    if json.isObject && json["kind"] == .string("CloseCRM") { return .objectValueValue(try Svix.ConnectorOptions.ObjectValueValue.coder.parse(json: json)) }
                    if json.isObject && json["kind"] == .string("CustomerIO") { return .objectValueValueValue(try Svix.ConnectorOptions.ObjectValueValueValue.coder.parse(json: json)) }
                    if json.isObject && json["kind"] == .string("DatadogTracing") { return .objectValueValueValueValue(try Svix.ConnectorOptions.ObjectValueValueValueValue.coder.parse(json: json)) }
                    if json.isObject && json["kind"] == .string("Discord") {
                        return .objectValueValueValueValueValue(try Svix.ConnectorOptions.ObjectValueValueValueValueValue.coder.parse(json: json))
                    }
                    if json.isObject && json["kind"] == .string("GrafanaCloudTracing") {
                        return .objectValueValueValueValueValueValue(try Svix.ConnectorOptions.ObjectValueValueValueValueValueValue.coder.parse(json: json))
                    }
                    if json.isObject && json["kind"] == .string("Hubspot") {
                        return .objectValueValueValueValueValueValueValue(try Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValue.coder.parse(json: json))
                    }
                    if json.isObject && json["kind"] == .string("Inngest") {
                        return .objectValueValueValueValueValueValueValueValue(try Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValue.coder.parse(json: json))
                    }
                    if json.isObject && json["kind"] == .string("Loops") {
                        return .objectValueValueValueValueValueValueValueValueValue(try Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValue.coder.parse(json: json))
                    }
                    if json.isObject && json["kind"] == .string("NewRelicTracing") {
                        return .objectValueValueValueValueValueValueValueValueValueValue(try Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValue.coder.parse(json: json))
                    }
                    if json.isObject && json["kind"] == .string("Otel") {
                        return .objectValueValueValueValueValueValueValueValueValueValueValue(
                            try Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValueValue.coder.parse(json: json)
                        )
                    }
                    if json.isObject && json["kind"] == .string("Resend") {
                        return .objectValueValueValueValueValueValueValueValueValueValueValueValue(
                            try Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValueValueValue.coder.parse(json: json)
                        )
                    }
                    if json.isObject && json["kind"] == .string("Salesforce") {
                        return .objectValueValueValueValueValueValueValueValueValueValueValueValueValue(
                            try Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValue.coder.parse(json: json)
                        )
                    }
                    if json.isObject && json["kind"] == .string("Segment") {
                        return .objectValueValueValueValueValueValueValueValueValueValueValueValueValueValue(
                            try Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValue.coder.parse(json: json)
                        )
                    }
                    if json.isObject && json["kind"] == .string("Sendgrid") {
                        return .objectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue(
                            try Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue.coder.parse(json: json)
                        )
                    }
                    if json.isObject && json["kind"] == .string("Slack") {
                        return .objectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue(
                            try Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue.coder.parse(json: json)
                        )
                    }
                    if json.isObject && json["kind"] == .string("Teams") {
                        return .objectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue(
                            try Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue.coder.parse(json: json)
                        )
                    }
                    if json.isObject && json["kind"] == .string("TriggerDev") {
                        return .objectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue(
                            try Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue.coder.parse(json: json)
                        )
                    }
                    if json.isObject && json["kind"] == .string("Windmill") {
                        return .objectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue(
                            try Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue.coder.parse(json: json)
                        )
                    }
                    if json.isObject && json["kind"] == .string("Zapier") {
                        return .objectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue(
                            try Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue.coder.parse(json: json)
                        )
                    }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .object(let value): try Svix.ConnectorOptions.Object.coder.json(value)
                    case .objectValue(let value): try Svix.ConnectorOptions.ObjectValue.coder.json(value)
                    case .objectValueValue(let value): try Svix.ConnectorOptions.ObjectValueValue.coder.json(value)
                    case .objectValueValueValue(let value): try Svix.ConnectorOptions.ObjectValueValueValue.coder.json(value)
                    case .objectValueValueValueValue(let value): try Svix.ConnectorOptions.ObjectValueValueValueValue.coder.json(value)
                    case .objectValueValueValueValueValue(let value): try Svix.ConnectorOptions.ObjectValueValueValueValueValue.coder.json(value)
                    case .objectValueValueValueValueValueValue(let value): try Svix.ConnectorOptions.ObjectValueValueValueValueValueValue.coder.json(value)
                    case .objectValueValueValueValueValueValueValue(let value): try Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValue.coder.json(value)
                    case .objectValueValueValueValueValueValueValueValue(let value): try Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValue.coder.json(value)
                    case .objectValueValueValueValueValueValueValueValueValue(let value): try Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValue.coder.json(value)
                    case .objectValueValueValueValueValueValueValueValueValueValue(let value): try Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValue.coder.json(value)

                    case .objectValueValueValueValueValueValueValueValueValueValueValue(let value):
                        try Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValueValue.coder.json(value)

                    case .objectValueValueValueValueValueValueValueValueValueValueValueValue(let value):
                        try Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValueValueValue.coder.json(value)

                    case .objectValueValueValueValueValueValueValueValueValueValueValueValueValue(let value):
                        try Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValue.coder.json(value)

                    case .objectValueValueValueValueValueValueValueValueValueValueValueValueValueValue(let value):
                        try Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValue.coder.json(value)

                    case .objectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue(let value):
                        try Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue.coder.json(value)

                    case .objectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue(let value):
                        try Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue.coder.json(value)

                    case .objectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue(let value):
                        try Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue.coder.json(value)

                    case .objectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue(let value):
                        try Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue.coder.json(value)

                    case .objectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue(let value):
                        try Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue.coder.json(value)

                    case .objectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue(let value):
                        try Svix.ConnectorOptions.ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue.coder.json(value)

                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var kind: String
        public var options: Svix.CustomConnectorOptions

        public init(kind: String, options: Svix.CustomConnectorOptions) {
            self.kind = kind
            self.options = options
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValue: Hashable, Sendable, JSON.Coded {
        public var kind: String

        public init(kind: String) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValue: Hashable, Sendable, JSON.Coded {
        public var kind: String

        public init(kind: String) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValue: Hashable, Sendable, JSON.Coded {
        public var kind: String

        public init(kind: String) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public var kind: String

        public init(kind: String) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public var kind: String

        public init(kind: String) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public var kind: String

        public init(kind: String) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public var kind: String

        public init(kind: String) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public var kind: String

        public init(kind: String) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public var kind: String

        public init(kind: String) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public var kind: String

        public init(kind: String) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public var kind: String

        public init(kind: String) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValueValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public var kind: String

        public init(kind: String) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValueValueValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public var kind: String

        public init(kind: String) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public var kind: String

        public init(kind: String) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public var kind: String

        public init(kind: String) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public var kind: String

        public init(kind: String) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public var kind: String

        public init(kind: String) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public var kind: String

        public init(kind: String) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public var kind: String

        public init(kind: String) {
            self.kind = kind
        }
    }
}

extension Svix.ConnectorOptions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValueValue: Hashable, Sendable, JSON.Coded {
        public var kind: String

        public init(kind: String) {
            self.kind = kind
        }
    }
}
