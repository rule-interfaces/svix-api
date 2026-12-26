public import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Management.Organization {
    public struct Member: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Management.Organization {
    public var member: Svix.Path.Management.Organization.Member { .init(contract: contract) }
}

extension Svix.Path.Management.Organization.Member {
    public func get(
        limit: UInt64? = nil,
        iterator: String? = nil,
        order: SvixContracts1.Management.Organization.Member.Request.GetQuery.Order? = nil
    ) async throws(Svix.Failure) -> Svix.ListResponseOrganizationMemberOut {
        try await self.contract.management.organization.member.get(SvixContracts1.Management.Organization.Member.Request.GetQuery(limit: limit, iterator: iterator, order: order))
    }
}
