public import Coder
public import IETF_RFC_3339
import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep {
    public struct Events: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.AppStep {
    public var events: Svix.Path.AppStep.Events { .init(contract: contract, appId: appId) }
}

extension Svix.Path.AppStep.Events {
    public func get(
        limit: UInt64? = nil,
        iterator: String? = nil,
        eventTypes: [String]? = nil,
        channels: [String]? = nil,
        after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Svix.Failure) -> Svix.MessageEventsOut {
        try await self.contract.app.events.get(
            appId: self.appId,
            SvixContracts1.App.Events.Request.GetQuery(limit: limit, iterator: iterator, eventTypes: eventTypes, channels: channels, after: after)
        )
    }
}
