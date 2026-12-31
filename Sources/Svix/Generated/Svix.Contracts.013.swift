import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Auth.App.Item.Endpoint.Token {
    public struct Rotate: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let endpointId: String
    }
}

extension Svix.Path.Auth.App.Item.Endpoint.Token {
    public var rotate: Svix.Path.Auth.App.Item.Endpoint.Token.Rotate { .init(contract: contract, appId: appId, endpointId: endpointId) }
}

extension Svix.Path.Auth.App.Item.Endpoint.Token.Rotate {
    public func create(expiry: Int64? = nil, oldTokenExpiry: Int64? = nil, idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.ApiTokenOut {
        try await self.contract.auth.app.poller.token.rotate.create(
            appId: self.appId,
            endpointId: self.endpointId,
            SvixContracts1.Auth.App.Poller.Token.Rotate.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.Auth.App.Poller.Token.Rotate.Request.Create(expiry: expiry, oldTokenExpiry: oldTokenExpiry)
        )
    }
}
