public import Svix_Contracts_2

extension Svix.Path.StreamStep.PollingEndpoint.Item {
    public struct ConsumerStep: Sendable {
        package let contract: SvixContracts.API
        package let streamId: String
        package let sinkId: String
        package let consumerId: String
    }
}

extension Svix.Path.StreamStep.PollingEndpoint.Item {
    public func consumer(_ consumerId: String) -> Svix.Path.StreamStep.PollingEndpoint.Item.ConsumerStep { .init(contract: contract, streamId: streamId, sinkId: sinkId, consumerId: consumerId) }
}

extension Svix.Path.StreamStep.PollingEndpoint.Item.ConsumerStep {
    public func get(
        limit: UInt64? = nil,
        leaseDurationMs: UInt64? = nil,
        startingPosition: SvixContracts2.Stream.PollingEndpoint.Consumer.Request.GetQuery.StartingPosition? = nil
    ) async throws(Svix.Failure) -> Svix.StreamPollerV2PollOut {
        try await self.contract.stream.pollingEndpoint.consumer.get(
            streamId: self.streamId,
            sinkId: self.sinkId,
            consumerId: self.consumerId,
            SvixContracts2.Stream.PollingEndpoint.Consumer.Request.GetQuery(limit: limit, leaseDurationMs: leaseDurationMs, startingPosition: startingPosition)
        )
    }

    public func commit(offset: UInt64, idempotencyKey: String? = nil) async throws(Svix.Failure) {
        try await self.contract.stream.pollingEndpoint.consumer.commit(
            streamId: self.streamId,
            sinkId: self.sinkId,
            consumerId: self.consumerId,
            SvixContracts2.Stream.PollingEndpoint.Consumer.Request.CommitHeaders(idempotencyKey: idempotencyKey),
            SvixContracts2.Stream.PollingEndpoint.Consumer.Request.Commit(offset: offset)
        )
    }
}
