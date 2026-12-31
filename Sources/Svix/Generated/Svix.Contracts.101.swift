public import JSON
import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.Msg {
    public struct Broadcast: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Msg {
    public var broadcast: Svix.Path.Msg.Broadcast { .init(contract: contract) }
}

extension Svix.Path.Msg.Broadcast {
    public func create(
        eventType: String,
        payload: JSON,
        eventId: String? = nil,
        channels: [String]? = nil,
        appIds: [String]? = nil,
        payloadRetentionPeriod: Int64? = nil,
        payloadRetentionHours: Int64? = nil,
        idempotencyKey: String? = nil
    ) async throws(Svix.Failure) -> Svix.MessageBroadcastOut {
        try await self.contract.msg.broadcast.create(
            SvixContracts2.Msg.Broadcast.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts2.Msg.Broadcast.Request.Create(
                eventType: eventType,
                payload: payload,
                eventId: eventId,
                channels: channels,
                appIds: appIds,
                payloadRetentionPeriod: payloadRetentionPeriod,
                payloadRetentionHours: payloadRetentionHours
            )
        )
    }
}
