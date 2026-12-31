import Svix_Contracts_1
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
    public func create(oneTimeToken: String, idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.OneTimeTokenOut {
        try await self.contract.auth.oneTimeToken.create(
            SvixContracts1.Auth.OneTimeToken.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.Auth.OneTimeToken.Request.Create(oneTimeToken: oneTimeToken)
        )
    }
}
