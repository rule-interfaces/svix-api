import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.Ingest.SourceStep.EndpointStep {
    public struct Transformation: Sendable {
        package let contract: SvixContracts.API
        package let sourceId: String
        package let endpointId: String
    }
}

extension Svix.Path.Ingest.SourceStep.EndpointStep {
    public var transformation: Svix.Path.Ingest.SourceStep.EndpointStep.Transformation { .init(contract: contract, sourceId: sourceId, endpointId: endpointId) }
}

extension Svix.Path.Ingest.SourceStep.EndpointStep.Transformation {
    public func get() async throws(Svix.Failure) -> Svix.IngestEndpointTransformationOut {
        try await self.contract.ingest.source.endpoint.transformation.get(sourceId: self.sourceId, endpointId: self.endpointId)
    }

    public func update(code: String? = nil, enabled: Bool? = nil, variables: [String: String]? = nil) async throws(Svix.Failure) {
        try await self.contract.ingest.source.endpoint.transformation.update(
            sourceId: self.sourceId,
            endpointId: self.endpointId,
            SvixContracts2.Ingest.Source.Endpoint.Transformation.Request.Update(code: code, enabled: enabled, variables: variables)
        )
    }
}
