public import Svix_Types

extension Svix.Path.AppStep {
    public struct Poller: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.AppStep {
    public var poller: Svix.Path.AppStep.Poller { .init(contract: contract, appId: appId) }
}
