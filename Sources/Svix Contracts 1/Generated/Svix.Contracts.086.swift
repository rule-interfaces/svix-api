public import Coder
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import Svix_Types

extension SvixContracts1.App.Autoconfig {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Endpoint: Endpoint.Interface, Sendable {
        public protocol Interface {
            func replace(appId: String, autoconfigId: String, _ request: SvixContracts1.App.Autoconfig.Endpoint.Request.Replace) async throws(Svix.Failure) -> Svix.EndpointOut
        }
    }
}

extension SvixContracts1.App.Autoconfig.Endpoint: HTTP.Interface {}

extension SvixContracts1.App.Autoconfig.Endpoint.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/app"
        \.appId
        "autoconfig"
        \.autoconfigId
        "endpoint"
        HTTP.Body.json(SvixContracts1.App.Autoconfig.Endpoint.Request.Replace.self)
    }
}

extension SvixContracts1.App.Autoconfig.Endpoint {
    public enum Request {}
}

extension SvixContracts1.App.Autoconfig.Endpoint.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var description: String?
        @Named("throttleRate")
        public var throttleRate: Int64?
        public var uid: String?
        public var disabled: Bool?
        @Named("eventTypes")
        public var eventTypes: [String]?
        public var channels: [String]?
        @Named("channelsQuery")
        public var channelsQuery: String?
        public var secret: String?
        public var metadata: [String: String]?
        public var headers: [String: String]?

        public init(
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            description: String? = nil,
            throttleRate: Int64? = nil,
            uid: String? = nil,
            disabled: Bool? = nil,
            eventTypes: [String]? = nil,
            channels: [String]? = nil,
            channelsQuery: String? = nil,
            secret: String? = nil,
            metadata: [String: String]? = nil,
            headers: [String: String]? = nil
        ) {
            self.url = url
            self.description = description
            self.throttleRate = throttleRate
            self.uid = uid
            self.disabled = disabled
            self.eventTypes = eventTypes
            self.channels = channels
            self.channelsQuery = channelsQuery
            self.secret = secret
            self.metadata = metadata
            self.headers = headers
        }
    }
}
