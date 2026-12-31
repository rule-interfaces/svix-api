import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RabbitMqConfigIn: Hashable, Sendable, JSON.Coded {
        public var uri: String
        @Named("routingKey")
        public var routingKey: String
        public var mandatory: Bool?

        public init(uri: String, routingKey: String, mandatory: Bool? = nil) {
            self.uri = uri
            self.routingKey = routingKey
            self.mandatory = mandatory
        }
    }
}
