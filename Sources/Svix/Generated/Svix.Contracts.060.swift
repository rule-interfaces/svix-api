import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.EventType.Export {
    public struct OpenapiJson: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.EventType.Export {
    public var openapiJson: Svix.Path.EventType.Export.OpenapiJson { .init(contract: contract) }
}

extension Svix.Path.EventType.Export.OpenapiJson {
    public func get(limit: UInt32? = nil) async throws(Svix.Failure) -> Svix.ExportEventTypeJsonOut {
        try await self.contract.eventType.export.openapiJson.get(SvixContracts2.EventType.Export.OpenapiJson.Request.GetQuery(limit: limit))
    }
}
