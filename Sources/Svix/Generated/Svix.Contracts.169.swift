import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.EndpointStep {
    public struct RateLimitStatus: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let endpointId: String
    }
}

extension Svix.Path.AppStep.EndpointStep {
    public var rateLimitStatus: Svix.Path.AppStep.EndpointStep.RateLimitStatus { .init(contract: contract, appId: appId, endpointId: endpointId) }
}

extension Svix.Path.AppStep.EndpointStep.RateLimitStatus {
    public func get() async throws(Svix.Failure) -> Svix.EndpointThrottleRateStatusOut { try await self.contract.app.endpoint.rateLimitStatus.get(appId: self.appId, endpointId: self.endpointId) }
}
