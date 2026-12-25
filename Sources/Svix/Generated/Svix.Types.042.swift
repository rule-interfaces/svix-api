import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointThrottleRateStatusOut: Hashable, Sendable, JSON.Coded {
        public var status: Svix.EndpointThrottleRateStatusOut.Status
        @Named("throttledSince")
        public var throttledSince: String?

        public init(status: Svix.EndpointThrottleRateStatusOut.Status, throttledSince: String? = nil) {
            self.status = status
            self.throttledSince = throttledSince
        }
    }
}

extension Svix.EndpointThrottleRateStatusOut {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case ok
        case rateLimited
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "Ok": .ok
                case "RateLimited": .rateLimited
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .ok: "Ok"
            case .rateLimited: "RateLimited"
            case .other(let value): value
            }
        }
    }
}
