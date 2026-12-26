public import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Auth.OneTimeToken {
    public struct Finalize: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Auth.OneTimeToken {
    public var finalize: Svix.Path.Auth.OneTimeToken.Finalize { .init(contract: contract) }
}

extension Svix.Path.Auth.OneTimeToken.Finalize {
    public func create(_ headers: SvixContracts1.Auth.OneTimeToken.Finalize.Request.CreateHeaders, _ request: SvixContracts1.Auth.OneTimeToken.Finalize.Request.Create) async throws(Svix.Failure) {
        try await self.contract.auth.oneTimeToken.finalize.create(headers, request)
    }
}
