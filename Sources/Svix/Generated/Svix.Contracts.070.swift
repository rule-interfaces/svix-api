public import Svix_Contracts_2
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
    public func create(_ headers: SvixContracts2.Stats.Usage.App.Request.CreateHeaders, _ request: SvixContracts2.Stats.Usage.App.Request.Create) async throws(Svix.Failure) -> Svix.AppUsageStatsOut {
        try await self.contract.stats.usage.app.create(headers, request)
    }
}
