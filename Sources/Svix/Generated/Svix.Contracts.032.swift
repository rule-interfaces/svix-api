public import Svix_Types

extension Svix.Path.Auth.Stream.Item.SinkStep {
    public struct Poller: Sendable {
        package let contract: SvixContracts.API
        package let streamId: String
        package let sinkId: String
    }
}

extension Svix.Path.Auth.Stream.Item.SinkStep {
    public var poller: Svix.Path.Auth.Stream.Item.SinkStep.Poller { .init(contract: contract, streamId: streamId, sinkId: sinkId) }
}
