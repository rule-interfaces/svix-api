public import Svix_Contracts_1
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
    public func create(
        _ headers: SvixContracts1.Auth.App.Poller.Token.Rotate.Request.CreateHeaders,
        _ request: SvixContracts1.Auth.App.Poller.Token.Rotate.Request.Create
    ) async throws(Svix.Failure) -> Svix.ApiTokenOut {
        try await self.contract.auth.app.poller.token.rotate.create(appId: self.appId, endpointId: self.endpointId, headers, request)
    }
}
