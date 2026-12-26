public import JSON
public import Svix_Contracts_1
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
    public func create(_ headers: SvixContracts1.App.Msg.Batch.Request.CreateHeaders, _ request: SvixContracts1.App.Msg.Batch.Request.Create) async throws(Svix.Failure) -> JSON {
        try await self.contract.app.msg.batch.create(appId: self.appId, headers, request)
    }
}
