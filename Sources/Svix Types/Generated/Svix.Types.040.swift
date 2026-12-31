public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointThrottleRateStatusOut: Hashable, Sendable, JSON.Coded {
        public var status: Svix.EndpointThrottleRateStatusOut.Status
        @Named("throttledSince")
        public var throttledSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(status: Svix.EndpointThrottleRateStatusOut.Status, throttledSince: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.status = status
            self.throttledSince = throttledSince
        }
    }
}

extension Svix.EndpointThrottleRateStatusOut.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Ok": .ok
            case "RateLimited": .rateLimited
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ok: "Ok"
        case .rateLimited: "RateLimited"
        case .other(let value): value
        }
    }
}

extension Svix.EndpointThrottleRateStatusOut {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ok
        case rateLimited
        case other(String)
    }
}
