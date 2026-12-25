import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MessageEndpointOut: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: Int64
        @Named("statusText")
        public var statusText: Svix.MessageEndpointOut.StatusText
        public var url: String
        public var description: String
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        @Named("nextAttempt")
        public var nextAttempt: String?
        @Named("throttleRate")
        public var throttleRate: Int64?
        public var uid: String?
        public var disabled: Bool?
        @Named("eventTypes")
        public var eventTypes: [String]?
        public var channels: [String]?
        @Named("channelsQuery")
        public var channelsQuery: String?
        public var expiry: String?

        public init(
            id: String,
            status: Int64,
            statusText: Svix.MessageEndpointOut.StatusText,
            url: String,
            description: String,
            createdAt: String,
            updatedAt: String,
            nextAttempt: String? = nil,
            throttleRate: Int64? = nil,
            uid: String? = nil,
            disabled: Bool? = nil,
            eventTypes: [String]? = nil,
            channels: [String]? = nil,
            channelsQuery: String? = nil,
            expiry: String? = nil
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

extension Svix.MessageEndpointOut {
    public enum StatusText: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case success
        case pending
        case fail
        case sending
        case canceled
        case other(String)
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
        public var rawValue: String {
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
}
