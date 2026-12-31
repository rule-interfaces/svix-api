public import JSON
import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.Msg {
    public struct Batch: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.AppStep.Msg {
    public var batch: Svix.Path.AppStep.Msg.Batch { .init(contract: contract, appId: appId) }
}

extension Svix.Path.AppStep.Msg.Batch {
    public func create(messages: [Svix.BatchMessageIn], idempotencyKey: String? = nil) async throws(Svix.Failure) -> JSON {
        try await self.contract.app.msg.batch.create(
            appId: self.appId,
            SvixContracts1.App.Msg.Batch.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.App.Msg.Batch.Request.Create(messages: messages)
        )
    }
}
