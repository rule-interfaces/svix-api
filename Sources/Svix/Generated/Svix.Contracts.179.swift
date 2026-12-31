public import JSON
import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.MsgStep {
    public struct EndpointStep: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let msgId: String
        package let endpointId: String
    }
}

extension Svix.Path.AppStep.MsgStep {
    public func endpoint(_ endpointId: String) -> Svix.Path.AppStep.MsgStep.EndpointStep { .init(contract: contract, appId: appId, msgId: msgId, endpointId: endpointId) }
}

extension Svix.Path.AppStep.MsgStep.EndpointStep {
    public func resend(idempotencyKey: String? = nil) async throws(Svix.Failure) -> JSON {
        try await self.contract.app.msg.endpoint.resend(
            appId: self.appId,
            msgId: self.msgId,
            endpointId: self.endpointId,
            SvixContracts1.App.Msg.Endpoint.Request.ResendHeaders(idempotencyKey: idempotencyKey)
        )
    }
}
