public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoConfigSubscriptionOut: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("tokenCensored")
        public var tokenCensored: String
        public var id: String
        public var status: Svix.AutoConfigSubscriptionOut.Status
        @Named("endpId")
        public var endpId: String?
        @Named("destId")
        public var destId: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            tokenCensored: String,
            id: String,
            status: Svix.AutoConfigSubscriptionOut.Status,
            endpId: String? = nil,
            destId: String? = nil
        ) {
            self.createdAt = createdAt
            self.tokenCensored = tokenCensored
            self.id = id
            self.status = status
            self.endpId = endpId
            self.destId = destId
        }
    }
}

extension Svix.AutoConfigSubscriptionOut.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "active": .active
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .active: "active"
        case .other(let value): value
        }
    }
}

extension Svix.AutoConfigSubscriptionOut {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case active
        case other(String)
    }
}
