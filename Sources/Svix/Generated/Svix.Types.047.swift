public import JSON
public import JSON_Macros

extension Svix {
    public enum AutoConfigSinkType: Hashable, Sendable, JSON.Coded {
        indirect case object(Svix.AutoConfigSinkType.Object)
        indirect case objectValue(Svix.AutoConfigSinkType.ObjectValue)
        case other(JSON)
        public static var coder: Svix.Alternatives<Self> {
            .init(
                read: { (json: JSON) throws(JSON.Error) in
                    if json.isObject && json["type"] == .string("poller") { return .object(try Svix.AutoConfigSinkType.Object.coder.parse(json: json)) }
                    if json.isObject && json["type"] == .string("http") { return .objectValue(try Svix.AutoConfigSinkType.ObjectValue.coder.parse(json: json)) }
                    return .other(json)
                },
                write: { (value: Self) throws(JSON.Error) in
                    switch value {
                    case .object(let value): try Svix.AutoConfigSinkType.Object.coder.json(value)
                    case .objectValue(let value): try Svix.AutoConfigSinkType.ObjectValue.coder.json(value)
                    case .other(let value): value
                    }
                }
            )
        }
    }
}

extension Svix.AutoConfigSinkType {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var config: Svix.SinkInCommon

        public init(type: String, config: Svix.SinkInCommon) {
            self.type = type
            self.config = config
        }
    }
}

extension Svix.AutoConfigSinkType {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObjectValue: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var config: Svix.EndpointIn

        public init(type: String, config: Svix.EndpointIn) {
            self.type = type
            self.config = config
        }
    }
}
