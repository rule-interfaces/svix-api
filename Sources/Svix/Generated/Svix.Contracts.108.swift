import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.Ingest.SourceStep.Token {
    public struct Rotate: Sendable {
        package let contract: SvixContracts.API
        package let sourceId: String
    }
}

extension Svix.Path.Ingest.SourceStep.Token {
    public var rotate: Svix.Path.Ingest.SourceStep.Token.Rotate { .init(contract: contract, sourceId: sourceId) }
}

extension Svix.Path.Ingest.SourceStep.Token.Rotate {
    public func create(gracePeriodSeconds: UInt32? = nil, idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.RotateTokenOut {
        try await self.contract.ingest.source.token.rotate.create(
            sourceId: self.sourceId,
            SvixContracts2.Ingest.Source.Token.Rotate.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts2.Ingest.Source.Token.Rotate.Request.Create(gracePeriodSeconds: gracePeriodSeconds)
        )
    }
}
