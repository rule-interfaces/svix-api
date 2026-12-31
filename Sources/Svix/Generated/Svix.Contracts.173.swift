public import Coder
public import IETF_RFC_3339
public import JSON
public import Svix_Contracts_1

extension Svix.Path.AppStep.EndpointStep.Msg {
    public struct TestAttempt: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let endpointId: String
    }
}

extension Svix.Path.AppStep.EndpointStep.Msg {
    public var testAttempt: Svix.Path.AppStep.EndpointStep.Msg.TestAttempt { .init(contract: contract, appId: appId, endpointId: endpointId) }
}

extension Svix.Path.AppStep.EndpointStep.Msg.TestAttempt {
    public func create(
        eventType: String,
        payload: JSON,
        eventId: String? = nil,
        channels: [String]? = nil,
        application: Svix.ApplicationIn? = nil,
        tags: [String]? = nil,
        transformationsParams: SvixContracts1.App.Endpoint.Msg.TestAttempt.Request.Create.TransformationsParams? = nil,
        deliverAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        payloadRetentionPeriod: Int64? = nil,
        payloadRetentionHours: Int64? = nil,
        idempotencyKey: String? = nil
    ) async throws(Svix.Failure) -> Svix.MessageAttemptOut {
        try await self.contract.app.endpoint.msg.testAttempt.create(
            appId: self.appId,
            endpointId: self.endpointId,
            SvixContracts1.App.Endpoint.Msg.TestAttempt.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.App.Endpoint.Msg.TestAttempt.Request.Create(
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
