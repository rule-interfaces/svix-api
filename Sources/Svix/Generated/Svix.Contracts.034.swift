import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Auth.Stream.Item.SinkStep.Poller.Token {
    public struct Rotate: Sendable {
        package let contract: SvixContracts.API
        package let streamId: String
        package let sinkId: String
    }
}

extension Svix.Path.Auth.Stream.Item.SinkStep.Poller.Token {
    public var rotate: Svix.Path.Auth.Stream.Item.SinkStep.Poller.Token.Rotate { .init(contract: contract, streamId: streamId, sinkId: sinkId) }
}

extension Svix.Path.Auth.Stream.Item.SinkStep.Poller.Token.Rotate {
    public func create(expiry: Int64? = nil, oldTokenExpiry: Int64? = nil, idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.ApiTokenOut {
        try await self.contract.auth.stream.sink.poller.token.rotate.create(
            streamId: self.streamId,
            sinkId: self.sinkId,
            SvixContracts1.Auth.Stream.Sink.Poller.Token.Rotate.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.Auth.Stream.Sink.Poller.Token.Rotate.Request.Create(expiry: expiry, oldTokenExpiry: oldTokenExpiry)
        )
    }
}
