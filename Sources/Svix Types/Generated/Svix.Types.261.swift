public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureServiceBusSimulateOut: Hashable, Sendable, JSON.Coded {
        public var messages: [Svix.AzureServiceBusMessageSimulateOut]

        public init(messages: [Svix.AzureServiceBusMessageSimulateOut]) {
            self.messages = messages
        }
    }
}
