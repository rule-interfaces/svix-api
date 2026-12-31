import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.Msg {
    public struct BulkExpunge: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.AppStep.Msg {
    public var bulkExpunge: Svix.Path.AppStep.Msg.BulkExpunge { .init(contract: contract, appId: appId) }
}

extension Svix.Path.AppStep.Msg.BulkExpunge {
    public func create(ids: [String]? = nil, idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.BulkExpungeContentsOut {
        try await self.contract.app.msg.bulkExpunge.create(
            appId: self.appId,
            SvixContracts1.App.Msg.BulkExpunge.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.App.Msg.BulkExpunge.Request.Create(ids: ids)
        )
    }
}
