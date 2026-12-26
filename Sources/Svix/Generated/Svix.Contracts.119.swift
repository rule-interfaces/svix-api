public import Coder
public import IETF_RFC_3339
import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.Stats {
    public struct Attempts: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.AppStep.Stats {
    public var attempts: Svix.Path.AppStep.Stats.Attempts { .init(contract: contract, appId: appId) }
}

extension Svix.Path.AppStep.Stats.Attempts {
    public func get(
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        eventTypes: [String]? = nil
    ) async throws(Svix.Failure) -> Svix.AppAttemptStatsOut {
        try await self.contract.app.stats.attempts.get(appId: self.appId, SvixContracts1.App.Stats.Attempts.Request.GetQuery(since: since, until: until, eventTypes: eventTypes))
    }
}
