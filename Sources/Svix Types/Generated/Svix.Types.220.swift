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
    public struct MessageEndpointOut: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: Int64
        @Named("statusText")
        public var statusText: Svix.MessageEndpointOut.StatusText
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var description: String
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("nextAttempt")
        public var nextAttempt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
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
            status: Int64,
            statusText: Svix.MessageEndpointOut.StatusText,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            description: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            nextAttempt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            throttleRate: Int64? = nil,
            uid: String? = nil,
            disabled: Bool? = nil,
            eventTypes: [String]? = nil,
            channels: [String]? = nil,
            channelsQuery: String? = nil,
            expiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.status = status
            self.statusText = statusText
            self.url = url
            self.description = description
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.nextAttempt = nextAttempt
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

extension Svix.MessageEndpointOut.StatusText {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "pending": .pending
            case "fail": .fail
            case "sending": .sending
            case "canceled": .canceled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .pending: "pending"
        case .fail: "fail"
        case .sending: "sending"
        case .canceled: "canceled"
        case .other(let value): value
        }
    }
}

extension Svix.MessageEndpointOut {
    public enum StatusText: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case pending
        case fail
        case sending
        case canceled
        case other(String)
    }
}
