public import Coder
public import IETF_RFC_3339
import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.EndpointStep {
    public struct AttemptStats: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let endpointId: String
    }
}

extension Svix.Path.AppStep.EndpointStep {
    public var attemptStats: Svix.Path.AppStep.EndpointStep.AttemptStats { .init(contract: contract, appId: appId, endpointId: endpointId) }
}

extension Svix.Path.AppStep.EndpointStep.AttemptStats {
    public func get(since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(Svix.Failure) -> Svix.EndpointAttemptStats {
        try await self.contract.app.endpoint.attemptStats.get(appId: self.appId, endpointId: self.endpointId, SvixContracts1.App.Endpoint.AttemptStats.Request.GetQuery(since: since, until: until))
    }
}
