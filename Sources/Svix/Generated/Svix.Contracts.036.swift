import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Auth.OneTimeToken {
    public struct Exchange: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Auth.OneTimeToken {
    public var exchange: Svix.Path.Auth.OneTimeToken.Exchange { .init(contract: contract) }
}

extension Svix.Path.Auth.OneTimeToken.Exchange {
    public func create(oneTimeToken: String, idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.OneTimeTokenOut {
        try await self.contract.auth.oneTimeToken.exchange.create(
            SvixContracts1.Auth.OneTimeToken.Exchange.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.Auth.OneTimeToken.Exchange.Request.Create(oneTimeToken: oneTimeToken)
        )
    }
}
