public import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Management.Authentication.Item {
    public struct ApiToken: Sendable {
        package let contract: SvixContracts.API
        package let envId: String
    }
}

extension Svix.Path.Management.Authentication.Item {
    public var apiToken: Svix.Path.Management.Authentication.Item.ApiToken { .init(contract: contract, envId: envId) }
}

extension Svix.Path.Management.Authentication.Item.ApiToken {
    public func get(
        limit: UInt64? = nil,
        iterator: String? = nil,
        order: SvixContracts1.Management.Authentication.ApiToken.Request.GetEnvIdQuery.Order? = nil
    ) async throws(Svix.Failure) -> Svix.ListResponseApiTokenCensoredOut {
        try await self.contract.management.authentication.apiToken.get(
            envId: self.envId,
            SvixContracts1.Management.Authentication.ApiToken.Request.GetEnvIdQuery(limit: limit, iterator: iterator, order: order)
        )
    }

    public func create(
        _ headers: SvixContracts1.Management.Authentication.ApiToken.Request.CreateHeaders,
        _ request: SvixContracts1.Management.Authentication.ApiToken.Request.Create
    ) async throws(Svix.Failure) -> Svix.ApiTokenOut {
        try await self.contract.management.authentication.apiToken.create(envId: self.envId, headers, request)
    }
}
