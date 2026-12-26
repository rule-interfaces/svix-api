public import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Auth {
    public struct OrgGroupAdminToken: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Auth {
    public var orgGroupAdminToken: Svix.Path.Auth.OrgGroupAdminToken { .init(contract: contract) }
}

extension Svix.Path.Auth.OrgGroupAdminToken {
    public func get(
        limit: UInt64? = nil,
        iterator: String? = nil,
        order: SvixContracts1.Auth.OrgGroupAdminToken.Request.GetQuery.Order? = nil
    ) async throws(Svix.Failure) -> Svix.ListResponseGlobalApiTokenCensoredOut {
        try await self.contract.auth.orgGroupAdminToken.get(SvixContracts1.Auth.OrgGroupAdminToken.Request.GetQuery(limit: limit, iterator: iterator, order: order))
    }

    public func create(
        _ headers: SvixContracts1.Auth.OrgGroupAdminToken.Request.CreateHeaders,
        _ request: SvixContracts1.Auth.OrgGroupAdminToken.Request.Create
    ) async throws(Svix.Failure) -> Svix.ApiTokenOut {
        try await self.contract.auth.orgGroupAdminToken.create(headers, request)
    }
}
