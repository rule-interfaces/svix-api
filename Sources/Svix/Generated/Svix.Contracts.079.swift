public import Coder
public import IETF_RFC_3339
import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.Stats.AppStep.Endpoint {
    public struct Attempt: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let endpointId: String
    }
}

extension Svix.Path.Stats.AppStep.Endpoint {
    public var attempt: Svix.Path.Stats.AppStep.Endpoint.Attempt { .init(contract: contract, appId: appId, endpointId: endpointId) }
}

extension Svix.Path.Stats.AppStep.Endpoint.Attempt {
    public func get(
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Svix.Failure) -> Svix.EndpointAttemptStatisticsResponse {
        try await self.contract.stats.app.ep.attempt.get(appId: self.appId, endpointId: self.endpointId, SvixContracts2.Stats.App.Ep.Attempt.Request.GetQuery(startDate: startDate, endDate: endDate))
    }
}
