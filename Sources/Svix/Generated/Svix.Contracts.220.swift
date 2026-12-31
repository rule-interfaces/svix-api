public import Svix_Types

extension Svix.Path.StreamStep.PollingEndpoint.Item {
    public struct Consumer: Sendable {
        package let contract: SvixContracts.API
        package let streamId: String
        package let sinkId: String
    }
}

extension Svix.Path.StreamStep.PollingEndpoint.Item {
    public var consumer: Svix.Path.StreamStep.PollingEndpoint.Item.Consumer { .init(contract: contract, streamId: streamId, sinkId: sinkId) }
}
