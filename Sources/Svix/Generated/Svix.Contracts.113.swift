import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.Ingest.SourceStep.EndpointStep.Secret {
    public struct Rotate: Sendable {
        package let contract: SvixContracts.API
        package let sourceId: String
        package let endpointId: String
    }
}

extension Svix.Path.Ingest.SourceStep.EndpointStep.Secret {
    public var rotate: Svix.Path.Ingest.SourceStep.EndpointStep.Secret.Rotate { .init(contract: contract, sourceId: sourceId, endpointId: endpointId) }
}

extension Svix.Path.Ingest.SourceStep.EndpointStep.Secret.Rotate {
    public func create(key: String? = nil, gracePeriodSeconds: UInt32? = nil, idempotencyKey: String? = nil) async throws(Svix.Failure) {
        try await self.contract.ingest.source.endpoint.secret.rotate.create(
            sourceId: self.sourceId,
            endpointId: self.endpointId,
            SvixContracts2.Ingest.Source.Endpoint.Secret.Rotate.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts2.Ingest.Source.Endpoint.Secret.Rotate.Request.Create(key: key, gracePeriodSeconds: gracePeriodSeconds)
        )
    }
}
