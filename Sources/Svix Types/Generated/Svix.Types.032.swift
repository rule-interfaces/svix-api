public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformationSimulateOut: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var payload: String
        public var cancel: Bool
        public var method: Svix.TransformationSimulateOut.Method?

        public init(url: Coder::Coder.Text<IETF.RFC.`3986`.URI>, payload: String, cancel: Bool, method: Svix.TransformationSimulateOut.Method? = nil) {
            self.url = url
            self.payload = payload
            self.cancel = cancel
            self.method = method
        }
    }
}

extension Svix.TransformationSimulateOut.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "POST": .post
            case "PUT": .put
            case "PATCH": .patch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .post: "POST"
        case .put: "PUT"
        case .patch: "PATCH"
        case .other(let value): value
        }
    }
}

extension Svix.TransformationSimulateOut {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case post
        case put
        case patch
        case other(String)
    }
}
