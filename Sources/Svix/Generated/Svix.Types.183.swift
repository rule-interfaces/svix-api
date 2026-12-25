import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OtelAttributeSimulateOut: Hashable, Sendable, JSON.Coded {
        @Named("typeUrl")
        public var typeUrl: String
        public var value: String

        public init(typeUrl: String, value: String) {
            self.typeUrl = typeUrl
            self.value = value
        }
    }
}
