public import Svix_Types

extension Svix.Path.Stats.AppStep {
    public struct Ep: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.Stats.AppStep {
    public var ep: Svix.Path.Stats.AppStep.Ep { .init(contract: contract, appId: appId) }
}
