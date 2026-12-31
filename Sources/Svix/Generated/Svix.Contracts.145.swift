public import Coder
public import IETF_RFC_3339
import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.Poller {
    public struct Item: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let sinkId: String
    }
}

extension Svix.Path.AppStep.Poller {
    public func callAsFunction(_ sinkId: String) -> Svix.Path.AppStep.Poller.Item { .init(contract: contract, appId: appId, sinkId: sinkId) }
}

extension Svix.Path.AppStep.Poller.Item {
    public func get(
        limit: UInt64? = nil,
        iterator: String? = nil,
        eventType: String? = nil,
        channel: String? = nil,
        after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Svix.Failure) -> Svix.PollingEndpointOut {
        try await self.contract.app.poller.get(
            appId: self.appId,
            sinkId: self.sinkId,
            SvixContracts1.App.Poller.Request.GetQuery(limit: limit, iterator: iterator, eventType: eventType, channel: channel, after: after)
        )
    }
}
