public import Svix_Types

extension Svix.Path.AppStep {
    public struct Stats: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.AppStep {
    public var stats: Svix.Path.AppStep.Stats { .init(contract: contract, appId: appId) }
}
