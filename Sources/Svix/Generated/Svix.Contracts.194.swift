public import Svix_Types

extension Svix.Path.AppStep.DestinationStep {
    public struct PollingEndpoint: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let destinationId: String
    }
}

extension Svix.Path.AppStep.DestinationStep {
    public var pollingEndpoint: Svix.Path.AppStep.DestinationStep.PollingEndpoint { .init(contract: contract, appId: appId, destinationId: destinationId) }
}
