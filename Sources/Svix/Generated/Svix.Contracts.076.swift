public import Coder
public import IETF_RFC_3339
public import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.Stats.AppStep {
    public struct Attempt: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.Stats.AppStep {
    public var attempt: Svix.Path.Stats.AppStep.Attempt { .init(contract: contract, appId: appId) }
}

extension Svix.Path.Stats.AppStep.Attempt {
    public func get(
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        period: SvixContracts2.Stats.App.Attempt.Request.GetQuery.Period? = nil,
        eventTypes: [String]? = nil
    ) async throws(Svix.Failure) -> Svix.AttemptStatisticsResponse {
        try await self.contract.stats.app.attempt.get(
            appId: self.appId,
            SvixContracts2.Stats.App.Attempt.Request.GetQuery(startDate: startDate, endDate: endDate, period: period, eventTypes: eventTypes)
        )
    }
}
