public import Coder
public import IETF_RFC_3339
import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.Poller.Item {
    public struct ConsumerStep: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let sinkId: String
        package let consumerId: String
    }
}

extension Svix.Path.AppStep.Poller.Item {
    public func consumer(_ consumerId: String) -> Svix.Path.AppStep.Poller.Item.ConsumerStep { .init(contract: contract, appId: appId, sinkId: sinkId, consumerId: consumerId) }
}

extension Svix.Path.AppStep.Poller.Item.ConsumerStep {
    public func seek(after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.PollingEndpointConsumerSeekOut {
        try await self.contract.app.poller.consumer.seek(
            appId: self.appId,
            sinkId: self.sinkId,
            consumerId: self.consumerId,
            SvixContracts1.App.Poller.Consumer.Request.SeekHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.App.Poller.Consumer.Request.Seek(after: after)
        )
    }

    public func get(limit: UInt64? = nil, iterator: String? = nil) async throws(Svix.Failure) -> Svix.PollingEndpointOut {
        try await self.contract.app.poller.consumer.get(
            appId: self.appId,
            sinkId: self.sinkId,
            consumerId: self.consumerId,
            SvixContracts1.App.Poller.Consumer.Request.GetQuery(limit: limit, iterator: iterator)
        )
    }
}
