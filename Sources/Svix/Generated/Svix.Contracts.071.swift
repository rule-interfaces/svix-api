public import Coder
public import IETF_RFC_3339
import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.Stats.Usage {
    public struct App: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Stats.Usage {
    public var app: Svix.Path.Stats.Usage.App { .init(contract: contract) }
}

extension Svix.Path.Stats.Usage.App {
    public func create(
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        appIds: [String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Svix.Failure) -> Svix.AppUsageStatsOut {
        try await self.contract.stats.usage.app.create(
            SvixContracts2.Stats.Usage.App.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts2.Stats.Usage.App.Request.Create(since: since, until: until, appIds: appIds)
        )
    }
}
