import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Auth.Dashboard {
    public struct Token: Sendable {
        package let contract: SvixContracts.API
        package let tokenId: String
    }
}

extension Svix.Path.Auth.Dashboard {
    public func token(_ tokenId: String) -> Svix.Path.Auth.Dashboard.Token { .init(contract: contract, tokenId: tokenId) }
}

extension Svix.Path.Auth.Dashboard.Token {
    public func delete() async throws(Svix.Failure) { try await self.contract.auth.dashboard.mcpToken.delete(tokenId: self.tokenId) }
}
