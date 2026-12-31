public import JSON
import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.EventType.Import {
    public struct Openapi: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.EventType.Import {
    public var openapi: Svix.Path.EventType.Import.Openapi { .init(contract: contract) }
}

extension Svix.Path.EventType.Import.Openapi {
    public func create(
        dryRun: Bool? = nil,
        replaceAll: Bool? = nil,
        spec: JSON? = nil,
        specRaw: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(Svix.Failure) -> Svix.EventTypeImportOpenApiOut {
        try await self.contract.eventType.`import`.openapi.create(
            SvixContracts2.EventType.Import.Openapi.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts2.EventType.Import.Openapi.Request.Create(dryRun: dryRun, replaceAll: replaceAll, spec: spec, specRaw: specRaw)
        )
    }
}
