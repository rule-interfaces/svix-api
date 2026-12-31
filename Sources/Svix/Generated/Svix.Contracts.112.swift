import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.Ingest.SourceStep.EndpointStep {
    public struct Secret: Sendable {
        package let contract: SvixContracts.API
        package let sourceId: String
        package let endpointId: String
    }
}

extension Svix.Path.Ingest.SourceStep.EndpointStep {
    public var secret: Svix.Path.Ingest.SourceStep.EndpointStep.Secret { .init(contract: contract, sourceId: sourceId, endpointId: endpointId) }
}

extension Svix.Path.Ingest.SourceStep.EndpointStep.Secret {
    public func get() async throws(Svix.Failure) -> Svix.IngestEndpointSecretOut { try await self.contract.ingest.source.endpoint.secret.get(sourceId: self.sourceId, endpointId: self.endpointId) }
}
