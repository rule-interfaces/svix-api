public import Coder
public import IETF_RFC_3339
public import JSON
public import Svix_Contracts_1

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
        eventType: String,
        payload: JSON,
        withContent: Bool? = nil,
        eventId: String? = nil,
        channels: [String]? = nil,
        application: Svix.ApplicationIn? = nil,
        tags: [String]? = nil,
        transformationsParams: SvixContracts1.App.Msg.Request.Create.TransformationsParams? = nil,
        deliverAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        payloadRetentionPeriod: Int64? = nil,
        payloadRetentionHours: Int64? = nil,
        idempotencyKey: String? = nil
    ) async throws(Svix.Failure) -> Svix.MessageOut {
        try await self.contract.app.msg.create(
            appId: self.appId,
            SvixContracts1.App.Msg.Request.CreateQuery(withContent: withContent),
            SvixContracts1.App.Msg.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.App.Msg.Request.Create(
                eventType: eventType,
                payload: payload,
                eventId: eventId,
                channels: channels,
                application: application,
                tags: tags,
                transformationsParams: transformationsParams,
                deliverAt: deliverAt,
                payloadRetentionPeriod: payloadRetentionPeriod,
                payloadRetentionHours: payloadRetentionHours
            )
        )
    }
}
