public import Svix_Types

extension Svix.Path.StreamStep {
    public struct PollingEndpoint: Sendable {
        package let contract: SvixContracts.API
        package let streamId: String
    }
}

extension Svix.Path.StreamStep {
    public var pollingEndpoint: Svix.Path.StreamStep.PollingEndpoint { .init(contract: contract, streamId: streamId) }
}
