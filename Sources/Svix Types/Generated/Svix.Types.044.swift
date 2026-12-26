public import JSON
public import JSON_Macros

extension Svix {
    public enum AutoConfigSinkType: Hashable, Sendable, JSON.Coded {
        indirect case poller(Svix.AutoConfigSinkType.Poller)
        indirect case http(Svix.AutoConfigSinkType.Http)
        case other(JSON)
    }
}

extension Svix.AutoConfigSinkType.Poller.TypeValue {
    public var description: String { rawValue }
}

extension Svix.AutoConfigSinkType.Poller {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case poller
    }
}

extension Svix.AutoConfigSinkType.Http.TypeValue {
    public var description: String { rawValue }
}

extension Svix.AutoConfigSinkType.Http {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case http
    }
}

extension Svix.AutoConfigSinkType {
    public static var coder: Svix.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("poller") { return .poller(try Svix.AutoConfigSinkType.Poller.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("http") { return .http(try Svix.AutoConfigSinkType.Http.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .poller(let value): try Svix.AutoConfigSinkType.Poller.coder.json(value)
                case .http(let value): try Svix.AutoConfigSinkType.Http.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Svix.AutoConfigSinkType {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Poller: Hashable, Sendable, JSON.Coded {
        public let type: Svix.AutoConfigSinkType.Poller.TypeValue
        public var config: Svix.SinkInCommon

        public init(config: Svix.SinkInCommon) {
            self.config = config
            self.type = .poller
        }

        private init(type: Svix.AutoConfigSinkType.Poller.TypeValue, config: Svix.SinkInCommon) {
            self.type = type
            self.config = config
        }
    }
}

extension Svix.AutoConfigSinkType {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Http: Hashable, Sendable, JSON.Coded {
        public let type: Svix.AutoConfigSinkType.Http.TypeValue
        public var config: Svix.EndpointIn

        public init(config: Svix.EndpointIn) {
            self.config = config
            self.type = .http
        }

        private init(type: Svix.AutoConfigSinkType.Http.TypeValue, config: Svix.EndpointIn) {
            self.type = type
            self.config = config
        }
    }
}
