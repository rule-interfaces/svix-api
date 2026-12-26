import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Auth.Stream.Item.SinkStep.Poller {
    public struct Token: Sendable {
        package let contract: SvixContracts.API
        package let streamId: String
        package let sinkId: String
    }
}

extension Svix.Path.Auth.Stream.Item.SinkStep.Poller {
    public var token: Svix.Path.Auth.Stream.Item.SinkStep.Poller.Token { .init(contract: contract, streamId: streamId, sinkId: sinkId) }
}

extension Svix.Path.Auth.Stream.Item.SinkStep.Poller.Token {
    public func get() async throws(Svix.Failure) -> Svix.ApiTokenOut { try await self.contract.auth.stream.sink.poller.token.get(streamId: self.streamId, sinkId: self.sinkId) }
}
