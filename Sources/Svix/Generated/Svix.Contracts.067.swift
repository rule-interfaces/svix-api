public import JSON
import Svix_Contracts_2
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
    public func create(eventTypes: [Svix.EventTypeIn]? = nil, settings: JSON? = nil, connectors: [Svix.ConnectorIn]? = nil, idempotencyKey: String? = nil) async throws(Svix.Failure) {
        try await self.contract.environment.`import`.create(
            SvixContracts2.Environment.Import.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts2.Environment.Import.Request.Create(eventTypes: eventTypes, settings: settings, connectors: connectors)
        )
    }
}
