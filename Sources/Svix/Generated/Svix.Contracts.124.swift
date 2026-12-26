public import Coder
public import IETF_RFC_3339
public import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep {
    public struct Msg: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.AppStep {
    public var msg: Svix.Path.AppStep.Msg { .init(contract: contract, appId: appId) }
}

extension Svix.Path.AppStep.Msg {
    public func get(
        limit: UInt64? = nil,
        iterator: String? = nil,
        channel: String? = nil,
        before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        after: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        withContent: Bool? = nil,
        tag: String? = nil,
        eventTypes: [String]? = nil
    ) async throws(Svix.Failure) -> Svix.ListResponseMessageOut {
        try await self.contract.app.msg.get(
            appId: self.appId,
            SvixContracts1.App.Msg.Request.GetAppIdQuery(limit: limit, iterator: iterator, channel: channel, before: before, after: after, withContent: withContent, tag: tag, eventTypes: eventTypes)
        )
    }

    public func create(
        _ query: SvixContracts1.App.Msg.Request.CreateQuery,
        _ headers: SvixContracts1.App.Msg.Request.CreateHeaders,
        _ request: SvixContracts1.App.Msg.Request.Create
    ) async throws(Svix.Failure) -> Svix.MessageOut {
        try await self.contract.app.msg.create(appId: self.appId, query, headers, request)
    }
}
