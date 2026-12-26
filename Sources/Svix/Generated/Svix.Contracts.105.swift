public import HTTP
public import HTTP_Router_Reply
public import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.Ingest {
    public struct SourceStep: Sendable {
        package let contract: SvixContracts.API
        package let sourceId: String
    }
}

extension Svix.Path.Ingest {
    public func source(_ sourceId: String) -> Svix.Path.Ingest.SourceStep { .init(contract: contract, sourceId: sourceId) }
}

extension Svix.Path.Ingest.SourceStep {
    public func get() async throws(Svix.Failure) -> Svix.IngestSourceOut { try await self.contract.ingest.source.get(sourceId: self.sourceId) }

    public func replace(
        name: String,
        type: SvixContracts2.Ingest.Source.Request.Replace.TypeValue,
        uid: String? = nil,
        metadata: [String: String]? = nil,
        config: SvixContracts2.Ingest.Source.Request.Replace.Config? = nil
    ) async throws(Svix.Failure) -> Svix.IngestSourceOut {
        try await self.contract.ingest.source.replace(sourceId: self.sourceId, SvixContracts2.Ingest.Source.Request.Replace(name: name, type: type, uid: uid, metadata: metadata, config: config)).body
    }

    public func update(name: String? = nil, uid: String? = nil, metadata: [String: String]? = nil) async throws(Svix.Failure) -> Svix.IngestSourceOut {
        try await self.contract.ingest.source.update(sourceId: self.sourceId, SvixContracts2.Ingest.Source.Request.Update(name: name, uid: uid, metadata: metadata))
    }

    public func delete() async throws(Svix.Failure) { try await self.contract.ingest.source.delete(sourceId: self.sourceId) }

    public func dashboard(
        _ headers: SvixContracts2.Ingest.Source.Request.DashboardHeaders,
        _ request: SvixContracts2.Ingest.Source.Request.Dashboard
    ) async throws(Svix.Failure) -> Svix.AppPortalAccessOut {
        try await self.contract.ingest.source.dashboard(sourceId: self.sourceId, headers, request)
    }

    public func replaceReply(
        name: String,
        type: SvixContracts2.Ingest.Source.Request.Replace.TypeValue,
        uid: String? = nil,
        metadata: [String: String]? = nil,
        config: SvixContracts2.Ingest.Source.Request.Replace.Config? = nil
    ) async throws(Svix.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Svix.IngestSourceOut> {
        try await self.contract.ingest.source.replace(sourceId: self.sourceId, SvixContracts2.Ingest.Source.Request.Replace(name: name, type: type, uid: uid, metadata: metadata, config: config))
    }
}
