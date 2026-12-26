import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Auth {
    public struct StreamLogout: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Auth {
    public var streamLogout: Svix.Path.Auth.StreamLogout { .init(contract: contract) }
}

extension Svix.Path.Auth.StreamLogout {
    public func create(idempotencyKey: String? = nil) async throws(Svix.Failure) {
        try await self.contract.auth.streamLogout.create(SvixContracts1.Auth.StreamLogout.Request.CreateHeaders(idempotencyKey: idempotencyKey))
    }
}
