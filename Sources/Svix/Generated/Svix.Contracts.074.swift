public import Svix_Types

extension Svix.Path.Stats {
    public struct AppStep: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.Stats {
    public func app(_ appId: String) -> Svix.Path.Stats.AppStep { .init(contract: contract, appId: appId) }
}
