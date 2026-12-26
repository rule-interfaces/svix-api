import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.Ingest.SourceStep.EndpointStep {
    public struct Headers: Sendable {
        package let contract: SvixContracts.API
        package let sourceId: String
        package let endpointId: String
    }
}

extension Svix.Path.Ingest.SourceStep.EndpointStep {
    public var headers: Svix.Path.Ingest.SourceStep.EndpointStep.Headers { .init(contract: contract, sourceId: sourceId, endpointId: endpointId) }
}

extension Svix.Path.Ingest.SourceStep.EndpointStep.Headers {
    public func get() async throws(Svix.Failure) -> Svix.IngestEndpointHeadersOut { try await self.contract.ingest.source.endpoint.headers.get(sourceId: self.sourceId, endpointId: self.endpointId) }

    public func replace(headers: [String: String]) async throws(Svix.Failure) {
        try await self.contract.ingest.source.endpoint.headers.replace(
            sourceId: self.sourceId,
            endpointId: self.endpointId,
            SvixContracts2.Ingest.Source.Endpoint.Headers.Request.Replace(headers: headers)
        )
    }
}
