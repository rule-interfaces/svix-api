public import Coder
public import IETF_RFC_3986
import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.Ingest.SourceStep {
    public struct EndpointStep: Sendable {
        package let contract: SvixContracts.API
        package let sourceId: String
        package let endpointId: String
    }
}

extension Svix.Path.Ingest.SourceStep {
    public func endpoint(_ endpointId: String) -> Svix.Path.Ingest.SourceStep.EndpointStep { .init(contract: contract, sourceId: sourceId, endpointId: endpointId) }
}

extension Svix.Path.Ingest.SourceStep.EndpointStep {
    public func get() async throws(Svix.Failure) -> Svix.IngestEndpointOut { try await self.contract.ingest.source.endpoint.get(sourceId: self.sourceId, endpointId: self.endpointId) }

    public func replace(
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        description: String? = nil,
        throttleRate: Int64? = nil,
        uid: String? = nil,
        disabled: Bool? = nil,
        metadata: [String: String]? = nil
    ) async throws(Svix.Failure) -> Svix.IngestEndpointOut {
        try await self.contract.ingest.source.endpoint.replace(
            sourceId: self.sourceId,
            endpointId: self.endpointId,
            SvixContracts2.Ingest.Source.Endpoint.Request.Replace(url: url, description: description, throttleRate: throttleRate, uid: uid, disabled: disabled, metadata: metadata)
        )
    }

    public func delete() async throws(Svix.Failure) { try await self.contract.ingest.source.endpoint.delete(sourceId: self.sourceId, endpointId: self.endpointId) }
}
