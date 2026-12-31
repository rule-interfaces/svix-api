public import Coder
public import IETF_RFC_3339
import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.Msg {
    public struct Search: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.AppStep.Msg {
    public var search: Svix.Path.AppStep.Msg.Search { .init(contract: contract, appId: appId) }
}

extension Svix.Path.AppStep.Msg.Search {
    public func create(
        limit: UInt64? = nil,
        iterator: String? = nil,
        channel: String? = nil,
        before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        withContent: Bool? = nil,
        tag: String? = nil,
        eventTypes: [String]? = nil
    ) async throws(Svix.Failure) -> Svix.ListResponseMessageOut {
        try await self.contract.app.msg.search.create(
            appId: self.appId,
            SvixContracts1.App.Msg.Search.Request.Create(limit: limit, iterator: iterator, channel: channel, before: before, after: after, withContent: withContent, tag: tag, eventTypes: eventTypes)
        )
    }
}
