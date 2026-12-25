import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension Svix.API.App.Autoconfig {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Destination: Destination.Interface, Sendable {
        public protocol Interface {
            func replace(appId: String, autoconfigId: String, _ request: Svix.API.App.Autoconfig.Destination.Request.Replace) async throws(Svix.Failure) -> Svix.DestinationOut
        }
    }
}

extension Svix.API.App.Autoconfig.Destination: HTTP.Interface {}

extension Svix.API.App.Autoconfig.Destination.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/app"
        \.appId
        "autoconfig"
        \.autoconfigId
        "destination"
        HTTP.Body.json(Svix.API.App.Autoconfig.Destination.Request.Replace.self)
    }
}

extension Svix.API.App.Autoconfig.Destination {
    public enum Request {}
}

extension Svix.API.App.Autoconfig.Destination.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var uid: String?
        public var status: Svix.API.App.Autoconfig.Destination.Request.Replace.Status?
        @Named("batchSize")
        public var batchSize: Int64?
        @Named("maxWaitSecs")
        public var maxWaitSecs: Int64?
        @Named("eventTypes")
        public var eventTypes: [String]?
        public var channels: [String]?
        public var metadata: [String: String]?

        public init(
            uid: String? = nil,
            status: Svix.API.App.Autoconfig.Destination.Request.Replace.Status? = nil,
            batchSize: Int64? = nil,
            maxWaitSecs: Int64? = nil,
            eventTypes: [String]? = nil,
            channels: [String]? = nil,
            metadata: [String: String]? = nil
        ) {
            self.uid = uid
            self.status = status
            self.batchSize = batchSize
            self.maxWaitSecs = maxWaitSecs
            self.eventTypes = eventTypes
            self.channels = channels
            self.metadata = metadata
        }
    }
}

extension Svix.API.App.Autoconfig.Destination.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case enabled
        case disabled
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "enabled": .enabled
                case "disabled": .disabled
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .enabled: "enabled"
            case .disabled: "disabled"
            case .other(let value): value
            }
        }
    }
}
