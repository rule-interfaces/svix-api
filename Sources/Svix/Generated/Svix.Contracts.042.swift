public import Svix_Contracts_1

extension Svix.Path.Management.Authentication.Item {
    public struct ApiKey: Sendable {
        package let contract: SvixContracts.API
        package let envId: String
    }
}

extension Svix.Path.Management.Authentication.Item {
    public var apiKey: Svix.Path.Management.Authentication.Item.ApiKey { .init(contract: contract, envId: envId) }
}

extension Svix.Path.Management.Authentication.Item.ApiKey {
    public func get(
        limit: UInt64? = nil,
        iterator: String? = nil,
        order: SvixContracts1.Management.Authentication.ApiKey.Request.GetEnvIdQuery.Order? = nil
    ) async throws(Svix.Failure) -> Svix.ListResponseApiKeyCensoredOut {
        try await self.contract.management.authentication.apiKey.get(
            envId: self.envId,
            SvixContracts1.Management.Authentication.ApiKey.Request.GetEnvIdQuery(limit: limit, iterator: iterator, order: order)
        )
    }

    public func create(name: String, scopes: [String]? = nil, idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.ApiKeyOut {
        try await self.contract.management.authentication.apiKey.create(
            envId: self.envId,
            SvixContracts1.Management.Authentication.ApiKey.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts1.Management.Authentication.ApiKey.Request.Create(name: name, scopes: scopes)
        )
    }
}
