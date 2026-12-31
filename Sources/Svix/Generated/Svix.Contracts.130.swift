import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.Msg.Precheck {
    public struct Active: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.AppStep.Msg.Precheck {
    public var active: Svix.Path.AppStep.Msg.Precheck.Active { .init(contract: contract, appId: appId) }
}

extension Svix.Path.AppStep.Msg.Precheck.Active {
    public func create(eventType: String, channels: [String]? = nil, idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.MessagePrecheckOut {
        try await self.contract.app.msg.precheck.active.create(
            appId: self.appId,
            SvixContracts1.App.Msg.Precheck.Active.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.App.Msg.Precheck.Active.Request.Create(eventType: eventType, channels: channels)
        )
    }
}
