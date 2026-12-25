public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformationSimulateOut: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var payload: String
        public var cancel: Bool
        public var method: Svix.TransformationSimulateOut.Method?

        public init(url: String, payload: String, cancel: Bool, method: Svix.TransformationSimulateOut.Method? = nil) {
            self.url = url
            self.payload = payload
            self.cancel = cancel
            self.method = method
        }
    }
}

extension Svix.TransformationSimulateOut {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case pOST
        case pUT
        case pATCH
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "POST": .pOST
                case "PUT": .pUT
                case "PATCH": .pATCH
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .pOST: "POST"
            case .pUT: "PUT"
            case .pATCH: "PATCH"
            case .other(let value): value
            }
        }
    }
}
