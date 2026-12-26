public import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.Ingest.SourceStep {
    public struct Endpoint: Sendable {
        package let contract: SvixContracts.API
        package let sourceId: String
    }
}

extension Svix.Path.Ingest.SourceStep {
    public var endpoint: Svix.Path.Ingest.SourceStep.Endpoint { .init(contract: contract, sourceId: sourceId) }
}

extension Svix.Path.Ingest.SourceStep.Endpoint {
    public func get(
        limit: UInt64? = nil,
        iterator: String? = nil,
        order: SvixContracts2.Ingest.Source.Endpoint.Request.GetSourceIdQuery.Order? = nil
    ) async throws(Svix.Failure) -> Svix.ListResponseIngestEndpointOut {
        try await self.contract.ingest.source.endpoint.get(sourceId: self.sourceId, SvixContracts2.Ingest.Source.Endpoint.Request.GetSourceIdQuery(limit: limit, iterator: iterator, order: order))
    }

    public func create(
        _ headers: SvixContracts2.Ingest.Source.Endpoint.Request.CreateHeaders,
        _ request: SvixContracts2.Ingest.Source.Endpoint.Request.Create
    ) async throws(Svix.Failure) -> Svix.IngestEndpointOut {
        try await self.contract.ingest.source.endpoint.create(sourceId: self.sourceId, headers, request)
    }
}
