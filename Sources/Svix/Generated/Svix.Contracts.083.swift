public import HTTP
public import HTTP_Router_Reply
import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.Stream.EventType {
    public struct Item: Sendable {
        package let contract: SvixContracts.API
        package let name: String
    }
}

extension Svix.Path.Stream.EventType {
    public func callAsFunction(_ name: String) -> Svix.Path.Stream.EventType.Item { .init(contract: contract, name: name) }
}

extension Svix.Path.Stream.EventType.Item {
    public func get() async throws(Svix.Failure) -> Svix.StreamEventTypeOut { try await self.contract.stream.eventType.get(name: self.name) }

    public func replace(
        name: String,
        description: String? = nil,
        featureFlags: [String]? = nil,
        featureFlagsQuery: String? = nil,
        deprecated: Bool? = nil,
        archived: Bool? = nil
    ) async throws(Svix.Failure) -> Svix.StreamEventTypeOut {
        try await self.contract.stream.eventType.replace(
            name: self.name,
            SvixContracts2.Stream.EventType.Request.Replace(
                name: name,
                description: description,
                featureFlags: featureFlags,
                featureFlagsQuery: featureFlagsQuery,
                deprecated: deprecated,
                archived: archived
            )
        ).body
    }

    public func update(
        description: String? = nil,
        featureFlags: [String]? = nil,
        featureFlagsQuery: String? = nil,
        deprecated: Bool? = nil,
        archived: Bool? = nil
    ) async throws(Svix.Failure) -> Svix.StreamEventTypeOut {
        try await self.contract.stream.eventType.update(
            name: self.name,
            SvixContracts2.Stream.EventType.Request.Update(description: description, featureFlags: featureFlags, featureFlagsQuery: featureFlagsQuery, deprecated: deprecated, archived: archived)
        )
    }

    public func delete(expunge: Bool? = nil) async throws(Svix.Failure) {
        try await self.contract.stream.eventType.delete(name: self.name, SvixContracts2.Stream.EventType.Request.DeleteQuery(expunge: expunge))
    }

    public func replaceReply(
        name: String,
        description: String? = nil,
        featureFlags: [String]? = nil,
        featureFlagsQuery: String? = nil,
        deprecated: Bool? = nil,
        archived: Bool? = nil
    ) async throws(Svix.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Svix.StreamEventTypeOut> {
        try await self.contract.stream.eventType.replace(
            name: self.name,
            SvixContracts2.Stream.EventType.Request.Replace(
                name: name,
                description: description,
                featureFlags: featureFlags,
                featureFlagsQuery: featureFlagsQuery,
                deprecated: deprecated,
                archived: archived
            )
        )
    }
}
