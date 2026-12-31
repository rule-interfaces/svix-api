public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BatchMessageIn: Hashable, Sendable, JSON.Coded {
        @Named("eventType")
        public var eventType: String
        public var payload: JSON
        @Named("eventId")
        public var eventId: String?
        public var channels: [String]?
        public var tags: [String]?
        @Named("transformationsParams")
        public var transformationsParams: Svix.BatchMessageIn.TransformationsParams?
        @Named("deliverAt")
        public var deliverAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("payloadRetentionPeriod")
        public var payloadRetentionPeriod: Int64?
        @Named("payloadRetentionHours")
        public var payloadRetentionHours: Int64?

        public init(
            eventType: String,
            payload: JSON,
            eventId: String? = nil,
            channels: [String]? = nil,
            tags: [String]? = nil,
            transformationsParams: Svix.BatchMessageIn.TransformationsParams? = nil,
            deliverAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            payloadRetentionPeriod: Int64? = nil,
            payloadRetentionHours: Int64? = nil
        ) {
            self.eventType = eventType
            self.payload = payload
            self.eventId = eventId
            self.channels = channels
            self.tags = tags
            self.transformationsParams = transformationsParams
            self.deliverAt = deliverAt
            self.payloadRetentionPeriod = payloadRetentionPeriod
            self.payloadRetentionHours = payloadRetentionHours
        }
    }
}

extension Svix.BatchMessageIn {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformationsParams: Hashable, Sendable, JSON.Coded {
        public var extra: JSON?
        @Rest
        public var additional: [String: JSON]

        public init(extra: JSON? = nil, additional: [String: JSON] = [:]) {
            self.extra = extra
            self.additional = additional
        }
    }
}
