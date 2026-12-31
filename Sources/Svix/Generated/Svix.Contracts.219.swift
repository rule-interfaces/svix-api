public import Svix_Types

extension Svix.Path.StreamStep.PollingEndpoint {
    public struct Item: Sendable {
        package let contract: SvixContracts.API
        package let streamId: String
        package let sinkId: String
    }
}

extension Svix.Path.StreamStep.PollingEndpoint {
    public func callAsFunction(_ sinkId: String) -> Svix.Path.StreamStep.PollingEndpoint.Item { .init(contract: contract, streamId: streamId, sinkId: sinkId) }
}
