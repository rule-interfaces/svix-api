import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Auth {
    public struct Logout: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Auth {
    public var logout: Svix.Path.Auth.Logout { .init(contract: contract) }
}

extension Svix.Path.Auth.Logout {
    public func create(idempotencyKey: String? = nil) async throws(Svix.Failure) {
        try await self.contract.auth.logout.create(SvixContracts1.Auth.Logout.Request.CreateHeaders(idempotencyKey: idempotencyKey))
    }
}
