public import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Auth {
    public struct OneTimeToken: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Auth {
    public var oneTimeToken: Svix.Path.Auth.OneTimeToken { .init(contract: contract) }
}

extension Svix.Path.Auth.OneTimeToken {
    public func create(
        _ headers: SvixContracts1.Auth.OneTimeToken.Request.CreateHeaders,
        _ request: SvixContracts1.Auth.OneTimeToken.Request.Create
    ) async throws(Svix.Failure) -> Svix.OneTimeTokenOut {
        try await self.contract.auth.oneTimeToken.create(headers, request)
    }
}
