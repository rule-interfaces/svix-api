import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SqsMessageSimulateOut: Hashable, Sendable, JSON.Coded {
        public var payload: String
        @Named("messageGroupId")
        public var messageGroupId: String?
        @Named("messageDeduplicationId")
        public var messageDeduplicationId: String?

        public init(payload: String, messageGroupId: String? = nil, messageDeduplicationId: String? = nil) {
            self.payload = payload
            self.messageGroupId = messageGroupId
            self.messageDeduplicationId = messageDeduplicationId
        }
    }
}
