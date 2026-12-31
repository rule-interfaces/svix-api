import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.StreamStep.Sink.Item.Secret {
    public struct Rotate: Sendable {
        package let contract: SvixContracts.API
        package let streamId: String
        package let sinkId: String
    }
}

extension Svix.Path.StreamStep.Sink.Item.Secret {
    public var rotate: Svix.Path.StreamStep.Sink.Item.Secret.Rotate { .init(contract: contract, streamId: streamId, sinkId: sinkId) }
}

extension Svix.Path.StreamStep.Sink.Item.Secret.Rotate {
    public func create(key: String? = nil, gracePeriodSeconds: UInt32? = nil, idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.SinkSecretRotateOut {
        try await self.contract.stream.sink.secret.rotate.create(
            streamId: self.streamId,
            sinkId: self.sinkId,
            SvixContracts2.Stream.Sink.Secret.Rotate.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts2.Stream.Sink.Secret.Rotate.Request.Create(key: key, gracePeriodSeconds: gracePeriodSeconds)
        )
    }
}
