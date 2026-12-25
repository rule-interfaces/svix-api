import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AutoConfigSubscriptionOut: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        @Named("tokenCensored")
        public var tokenCensored: String
        public var id: String
        public var status: Svix.AutoConfigSubscriptionOut.Status
        @Named("endpId")
        public var endpId: String?
        @Named("destId")
        public var destId: String?

        public init(createdAt: String, tokenCensored: String, id: String, status: Svix.AutoConfigSubscriptionOut.Status, endpId: String? = nil, destId: String? = nil) {
            self.createdAt = createdAt
            self.tokenCensored = tokenCensored
            self.id = id
            self.status = status
            self.endpId = endpId
            self.destId = destId
        }
    }
}

extension Svix.AutoConfigSubscriptionOut {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case pending
        case active
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "pending": .pending
                case "active": .active
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .pending: "pending"
            case .active: "active"
            case .other(let value): value
            }
        }
    }
}
