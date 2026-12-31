public import Svix_Contracts_1

extension Svix.Path.AppStep.PollingEndpoint.Item {
    public struct ConsumerStep: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let sinkId: String
        package let consumerId: String
    }
}

extension Svix.Path.AppStep.PollingEndpoint.Item {
    public func consumer(_ consumerId: String) -> Svix.Path.AppStep.PollingEndpoint.Item.ConsumerStep { .init(contract: contract, appId: appId, sinkId: sinkId, consumerId: consumerId) }
}

extension Svix.Path.AppStep.PollingEndpoint.Item.ConsumerStep {
    public func get(
        limit: UInt64? = nil,
        leaseDurationMs: UInt64? = nil,
        startingPosition: SvixContracts1.App.PollingEndpoint.Consumer.Request.GetQuery.StartingPosition? = nil
    ) async throws(Svix.Failure) -> Svix.PollerV2PollOut {
        try await self.contract.app.pollingEndpoint.consumer.get(
            appId: self.appId,
            sinkId: self.sinkId,
            consumerId: self.consumerId,
            SvixContracts1.App.PollingEndpoint.Consumer.Request.GetQuery(limit: limit, leaseDurationMs: leaseDurationMs, startingPosition: startingPosition)
        )
    }

    public func commit(offset: UInt64, idempotencyKey: String? = nil) async throws(Svix.Failure) {
        try await self.contract.app.pollingEndpoint.consumer.commit(
            appId: self.appId,
            sinkId: self.sinkId,
            consumerId: self.consumerId,
            SvixContracts1.App.PollingEndpoint.Consumer.Request.CommitHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.App.PollingEndpoint.Consumer.Request.Commit(offset: offset)
        )
    }
}
