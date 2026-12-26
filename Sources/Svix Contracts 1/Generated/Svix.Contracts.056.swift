public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Svix_Types

extension SvixContracts1.App.Endpoint {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RateLimitStatus: RateLimitStatus.Interface, Sendable {
        public protocol Interface {
            func get(appId: String, endpointId: String) async throws(Svix.Failure) -> Svix.EndpointThrottleRateStatusOut
        }
    }
}

extension SvixContracts1.App.Endpoint.RateLimitStatus: HTTP.Interface {}

extension SvixContracts1.App.Endpoint.RateLimitStatus.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/app"
        \.appId
        "endpoint"
        \.endpointId
        "rate-limit-status"
    }
}
