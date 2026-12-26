import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RabbitMqConfigPatch: Hashable, Sendable, JSON.Coded {
        @Named("routingKey")
        public var routingKey: String?
        public var uri: String?
        public var mandatory: Bool?

        public init(routingKey: String? = nil, uri: String? = nil, mandatory: Bool? = nil) {
            self.routingKey = routingKey
            self.uri = uri
            self.mandatory = mandatory
        }
    }
}
