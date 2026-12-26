public import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.Ingest {
    public struct Source: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Ingest {
    public var source: Svix.Path.Ingest.Source { .init(contract: contract) }
}

extension Svix.Path.Ingest.Source {
    public func get(limit: UInt64? = nil, iterator: String? = nil, order: SvixContracts2.Ingest.Source.Request.GetQuery.Order? = nil) async throws(Svix.Failure) -> Svix.ListResponseIngestSourceOut {
        try await self.contract.ingest.source.get(SvixContracts2.Ingest.Source.Request.GetQuery(limit: limit, iterator: iterator, order: order))
    }

    public func create(_ headers: SvixContracts2.Ingest.Source.Request.CreateHeaders, _ request: SvixContracts2.Ingest.Source.Request.Create) async throws(Svix.Failure) -> Svix.IngestSourceOut {
        try await self.contract.ingest.source.create(headers, request)
    }
}
