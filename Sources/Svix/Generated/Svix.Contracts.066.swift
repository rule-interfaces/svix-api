import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.Environment {
    public struct Export: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Environment {
    public var export: Svix.Path.Environment.Export { .init(contract: contract) }
}

extension Svix.Path.Environment.Export {
    public func create(idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.EnvironmentOut {
        try await self.contract.environment.export.create(SvixContracts2.Environment.Export.Request.CreateHeaders(idempotencyKey: idempotencyKey))
    }
}
