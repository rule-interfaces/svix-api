public import HTTP
public import HTTP_Router_Reply
import Svix_Contracts_2
public import Svix_Types

extension Svix.Path {
    public struct StreamStep: Sendable {
        package let contract: SvixContracts.API
        package let streamId: String
    }
}

extension Svix.Path {
    public func stream(_ streamId: String) -> Svix.Path.StreamStep { .init(contract: contract, streamId: streamId) }
}

extension Svix.Path.StreamStep {
    public func get() async throws(Svix.Failure) -> Svix.StreamOut { try await self.contract.stream.get(streamId: self.streamId) }

    public func replace(name: String, uid: String? = nil, metadata: [String: String]? = nil) async throws(Svix.Failure) -> Svix.StreamOut {
        try await self.contract.stream.replace(streamId: self.streamId, SvixContracts2.Stream.Request.Replace(name: name, uid: uid, metadata: metadata)).body
    }

    public func update(description: String? = nil, uid: String? = nil, metadata: [String: String]? = nil) async throws(Svix.Failure) -> Svix.StreamOut {
        try await self.contract.stream.update(streamId: self.streamId, SvixContracts2.Stream.Request.Update(description: description, uid: uid, metadata: metadata))
    }

    public func delete() async throws(Svix.Failure) { try await self.contract.stream.delete(streamId: self.streamId) }

    public func replaceReply(name: String, uid: String? = nil, metadata: [String: String]? = nil) async throws(Svix.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Svix.StreamOut> {
        try await self.contract.stream.replace(streamId: self.streamId, SvixContracts2.Stream.Request.Replace(name: name, uid: uid, metadata: metadata))
    }
}
