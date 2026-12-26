public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointOut: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var metadata: [String: String]
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var description: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("throttleRate")
        public var throttleRate: Int64?
        public var uid: String?
        public var disabled: Bool?
        @Named("eventTypes")
        public var eventTypes: [String]?
        public var channels: [String]?
        @Named("channelsQuery")
        public var channelsQuery: String?
        public var expiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            metadata: [String: String],
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            description: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            throttleRate: Int64? = nil,
            uid: String? = nil,
            disabled: Bool? = nil,
            eventTypes: [String]? = nil,
            channels: [String]? = nil,
            channelsQuery: String? = nil,
            expiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.metadata = metadata
            self.url = url
            self.description = description
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.throttleRate = throttleRate
            self.uid = uid
            self.disabled = disabled
            self.eventTypes = eventTypes
            self.channels = channels
            self.channelsQuery = channelsQuery
            self.expiry = expiry
        }
    }
}
