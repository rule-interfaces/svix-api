public import Svix_Contracts_2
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
        _ headers: SvixContracts2.EventType.Import.Openapi.Request.CreateHeaders,
        _ request: SvixContracts2.EventType.Import.Openapi.Request.Create
    ) async throws(Svix.Failure) -> Svix.EventTypeImportOpenApiOut {
        try await self.contract.eventType.`import`.openapi.create(headers, request)
    }
}
