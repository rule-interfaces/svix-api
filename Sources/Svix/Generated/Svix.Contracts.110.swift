public import Coder
public import IETF_RFC_3986
public import Svix_Contracts_2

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
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        description: String? = nil,
        throttleRate: Int64? = nil,
        uid: String? = nil,
        disabled: Bool? = nil,
        secret: String? = nil,
        metadata: [String: String]? = nil,
        headers: [String: String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(Svix.Failure) -> Svix.IngestEndpointOut {
        try await self.contract.ingest.source.endpoint.create(
            sourceId: self.sourceId,
            SvixContracts2.Ingest.Source.Endpoint.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts2.Ingest.Source.Endpoint.Request.Create(
                url: url,
                description: description,
                throttleRate: throttleRate,
                uid: uid,
                disabled: disabled,
                secret: secret,
                metadata: metadata,
                headers: headers
            )
        )
    }
}
