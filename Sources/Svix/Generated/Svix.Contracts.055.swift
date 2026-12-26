import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.App.Stats {
    public struct CountActive: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.App.Stats {
    public var countActive: Svix.Path.App.Stats.CountActive { .init(contract: contract) }
}

extension Svix.Path.App.Stats.CountActive {
    public func get(excludeSvixPlay: Bool? = nil, excludeDisabled: Bool? = nil) async throws(Svix.Failure) -> Svix.ActiveAppCount {
        try await self.contract.app.stats.countActive.get(SvixContracts1.App.Stats.CountActive.Request.GetQuery(excludeSvixPlay: excludeSvixPlay, excludeDisabled: excludeDisabled))
    }
}
