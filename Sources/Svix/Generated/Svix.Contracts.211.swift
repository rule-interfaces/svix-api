import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.StreamStep.Sink.Item {
    public struct Secret: Sendable {
        package let contract: SvixContracts.API
        package let streamId: String
        package let sinkId: String
    }
}

extension Svix.Path.StreamStep.Sink.Item {
    public var secret: Svix.Path.StreamStep.Sink.Item.Secret { .init(contract: contract, streamId: streamId, sinkId: sinkId) }
}

extension Svix.Path.StreamStep.Sink.Item.Secret {
    public func get() async throws(Svix.Failure) -> Svix.SinkSecretOut { try await self.contract.stream.sink.secret.get(streamId: self.streamId, sinkId: self.sinkId) }
}
