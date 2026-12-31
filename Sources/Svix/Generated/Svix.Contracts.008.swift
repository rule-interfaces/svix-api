import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Auth.App {
    public struct Item: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.Auth.App {
    public func callAsFunction(_ appId: String) -> Svix.Path.Auth.App.Item { .init(contract: contract, appId: appId) }
}

extension Svix.Path.Auth.App.Item {
    public func expireAll(expiry: Int64? = nil, sessionIds: [String]? = nil, idempotencyKey: String? = nil) async throws(Svix.Failure) {
        try await self.contract.auth.app.expireAll(
            appId: self.appId,
            SvixContracts1.Auth.App.Request.ExpireAllHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.Auth.App.Request.ExpireAll(expiry: expiry, sessionIds: sessionIds)
        )
    }

    public func createMessageToken(name: String, expiry: UInt64? = nil, idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.ApiTokenOut {
        try await self.contract.auth.app.createMessageToken(
            appId: self.appId,
            SvixContracts1.Auth.App.Request.CreateMessageTokenHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.Auth.App.Request.CreateMessageToken(name: name, expiry: expiry)
        )
    }
}
