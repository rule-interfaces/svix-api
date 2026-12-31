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
    public struct MessageAttemptOut: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var response: String
        @Named("responseStatusCode")
        public var responseStatusCode: Int64
        @Named("responseDurationMs")
        public var responseDurationMs: Int64
        public var status: Int64
        @Named("statusText")
        public var statusText: Svix.MessageAttemptOut.StatusText
        @Named("triggerType")
        public var triggerType: Int64
        @Named("msgId")
        public var msgId: String
        @Named("endpointId")
        public var endpointId: String
        public var id: String
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var msg: Svix.MessageOut?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            response: String,
            responseStatusCode: Int64,
            responseDurationMs: Int64,
            status: Int64,
            statusText: Svix.MessageAttemptOut.StatusText,
            triggerType: Int64,
            msgId: String,
            endpointId: String,
            id: String,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            msg: Svix.MessageOut? = nil
        ) {
            self.url = url
            self.response = response
            self.responseStatusCode = responseStatusCode
            self.responseDurationMs = responseDurationMs
            self.status = status
            self.statusText = statusText
            self.triggerType = triggerType
            self.msgId = msgId
            self.endpointId = endpointId
            self.id = id
            self.timestamp = timestamp
            self.msg = msg
        }
    }
}

extension Svix.MessageAttemptOut.StatusText {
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

extension Svix.MessageAttemptOut {
    public enum StatusText: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case pending
        case fail
        case sending
        case canceled
        case other(String)
    }
}
