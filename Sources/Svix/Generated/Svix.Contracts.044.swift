public import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Management {
    public struct CustomDomain: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Management {
    public var customDomain: Svix.Path.Management.CustomDomain { .init(contract: contract) }
}

extension Svix.Path.Management.CustomDomain {
    public func get(
        limit: UInt64? = nil,
        iterator: String? = nil,
        order: SvixContracts1.Management.CustomDomain.Request.GetQuery.Order? = nil
    ) async throws(Svix.Failure) -> Svix.ListResponseCustomDomainOut {
        try await self.contract.management.customDomain.get(SvixContracts1.Management.CustomDomain.Request.GetQuery(limit: limit, iterator: iterator, order: order))
    }

    public func create(
        _ headers: SvixContracts1.Management.CustomDomain.Request.CreateHeaders,
        _ request: SvixContracts1.Management.CustomDomain.Request.Create
    ) async throws(Svix.Failure) -> Svix.CustomDomainOut {
        try await self.contract.management.customDomain.create(headers, request)
    }
}
