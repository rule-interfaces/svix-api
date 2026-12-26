public import Svix_Contracts_1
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
    public func create(
        _ headers: SvixContracts1.Auth.OneTimeToken.Exchange.Request.CreateHeaders,
        _ request: SvixContracts1.Auth.OneTimeToken.Exchange.Request.Create
    ) async throws(Svix.Failure) -> Svix.OneTimeTokenOut {
        try await self.contract.auth.oneTimeToken.exchange.create(headers, request)
    }
}
