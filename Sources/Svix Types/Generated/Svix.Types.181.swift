public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenericWebhookConfig: Hashable, Sendable, JSON.Coded {
        public var response: Svix.GenericWebhookResponse?

        public init(response: Svix.GenericWebhookResponse? = nil) {
            self.response = response
        }
    }
}
