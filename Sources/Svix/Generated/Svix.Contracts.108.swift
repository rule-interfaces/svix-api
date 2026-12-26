public import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.Ingest.SourceStep {
    public struct Log: Sendable {
        package let contract: SvixContracts.API
        package let sourceId: String
    }
}

extension Svix.Path.Ingest.SourceStep {
    public var log: Svix.Path.Ingest.SourceStep.Log { .init(contract: contract, sourceId: sourceId) }
}

extension Svix.Path.Ingest.SourceStep.Log {
    public func get(limit: UInt64? = nil, iterator: String? = nil, order: SvixContracts2.Ingest.Source.Log.Request.GetQuery.Order? = nil) async throws(Svix.Failure) -> Svix.ListResponseIngestLogOut {
        try await self.contract.ingest.source.log.get(sourceId: self.sourceId, SvixContracts2.Ingest.Source.Log.Request.GetQuery(limit: limit, iterator: iterator, order: order))
    }
}
