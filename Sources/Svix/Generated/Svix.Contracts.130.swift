import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.Msg {
    public struct ExpungeAllContents: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.AppStep.Msg {
    public var expungeAllContents: Svix.Path.AppStep.Msg.ExpungeAllContents { .init(contract: contract, appId: appId) }
}

extension Svix.Path.AppStep.Msg.ExpungeAllContents {
    public func create(idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.ExpungeAllContentsOut {
        try await self.contract.app.msg.expungeAllContents.create(appId: self.appId, SvixContracts1.App.Msg.ExpungeAllContents.Request.CreateHeaders(idempotencyKey: idempotencyKey))
    }
}
