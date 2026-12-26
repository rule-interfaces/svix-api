import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.Management.Environment {
    public struct Item: Sendable {
        package let contract: SvixContracts.API
        package let envId: String
    }
}

extension Svix.Path.Management.Environment {
    public func callAsFunction(_ envId: String) -> Svix.Path.Management.Environment.Item { .init(contract: contract, envId: envId) }
}

extension Svix.Path.Management.Environment.Item {
    public func get() async throws(Svix.Failure) -> Svix.EnvironmentModelOut { try await self.contract.management.environment.get(envId: self.envId) }

    public func replace(name: String) async throws(Svix.Failure) -> Svix.EnvironmentModelOut {
        try await self.contract.management.environment.replace(envId: self.envId, SvixContracts1.Management.Environment.Request.Replace(name: name))
    }

    public func delete() async throws(Svix.Failure) { try await self.contract.management.environment.delete(envId: self.envId) }
}
