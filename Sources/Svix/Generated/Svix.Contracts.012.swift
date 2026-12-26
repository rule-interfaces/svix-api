import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Auth.App.Item.Endpoint {
    public struct Token: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let endpointId: String
    }
}

extension Svix.Path.Auth.App.Item.Endpoint {
    public var token: Svix.Path.Auth.App.Item.Endpoint.Token { .init(contract: contract, appId: appId, endpointId: endpointId) }
}

extension Svix.Path.Auth.App.Item.Endpoint.Token {
    public func get() async throws(Svix.Failure) -> Svix.ApiTokenOut { try await self.contract.auth.app.poller.token.get(appId: self.appId, endpointId: self.endpointId) }
}
