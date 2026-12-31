import Svix_Contracts_2
public import Svix_Types

extension Svix.Path {
    public struct Health: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path {
    public var health: Svix.Path.Health { .init(contract: contract) }
}

extension Svix.Path.Health {
    public func get() async throws(Svix.Failure) { try await self.contract.health.get() }
}
