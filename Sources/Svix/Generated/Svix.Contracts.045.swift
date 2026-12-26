public import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Management {
    public struct Environment: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Management {
    public var environment: Svix.Path.Management.Environment { .init(contract: contract) }
}

extension Svix.Path.Management.Environment {
    public func get(
        limit: UInt64? = nil,
        iterator: String? = nil,
        order: SvixContracts1.Management.Environment.Request.GetQuery.Order? = nil
    ) async throws(Svix.Failure) -> Svix.ListResponseEnvironmentModelOut {
        try await self.contract.management.environment.get(SvixContracts1.Management.Environment.Request.GetQuery(limit: limit, iterator: iterator, order: order))
    }

    public func create(
        _ headers: SvixContracts1.Management.Environment.Request.CreateHeaders,
        _ request: SvixContracts1.Management.Environment.Request.Create
    ) async throws(Svix.Failure) -> Svix.EnvironmentModelOut {
        try await self.contract.management.environment.create(headers, request)
    }
}
