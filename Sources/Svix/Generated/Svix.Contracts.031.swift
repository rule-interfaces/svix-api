public import Svix_Types

extension Svix.Path.Auth.Stream.Item {
    public struct SinkStep: Sendable {
        package let contract: SvixContracts.API
        package let streamId: String
        package let sinkId: String
    }
}

extension Svix.Path.Auth.Stream.Item {
    public func sink(_ sinkId: String) -> Svix.Path.Auth.Stream.Item.SinkStep { .init(contract: contract, streamId: streamId, sinkId: sinkId) }
}
