import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.EventType.Export {
    public struct Openapi: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.EventType.Export {
    public var openapi: Svix.Path.EventType.Export.Openapi { .init(contract: contract) }
}

extension Svix.Path.EventType.Export.Openapi {
    public func create(idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.ExportEventTypeOut {
        try await self.contract.eventType.export.openapi.create(SvixContracts2.EventType.Export.Openapi.Request.CreateHeaders(idempotencyKey: idempotencyKey))
    }
}
