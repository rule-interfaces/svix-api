public import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.Environment {
    public struct Import: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Environment {
    public var `import`: Svix.Path.Environment.Import { .init(contract: contract) }
}

extension Svix.Path.Environment.Import {
    public func create(_ headers: SvixContracts2.Environment.Import.Request.CreateHeaders, _ request: SvixContracts2.Environment.Import.Request.Create) async throws(Svix.Failure) {
        try await self.contract.environment.`import`.create(headers, request)
    }
}
