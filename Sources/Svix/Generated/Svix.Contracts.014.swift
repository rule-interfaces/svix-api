import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Auth.App.Item {
    public struct Token: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let tokenId: String
    }
}

extension Svix.Path.Auth.App.Item {
    public func token(_ tokenId: String) -> Svix.Path.Auth.App.Item.Token { .init(contract: contract, appId: appId, tokenId: tokenId) }
}

extension Svix.Path.Auth.App.Item.Token {
    public func delete() async throws(Svix.Failure) { try await self.contract.auth.app.mcpToken.delete(appId: self.appId, tokenId: self.tokenId) }
}
