public import Svix_Types

extension Svix.Path.AppStep {
    public struct PollingEndpoint: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.AppStep {
    public var pollingEndpoint: Svix.Path.AppStep.PollingEndpoint { .init(contract: contract, appId: appId) }
}
