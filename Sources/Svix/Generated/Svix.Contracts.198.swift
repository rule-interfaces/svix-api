public import HTTP
public import HTTP_Router_Reply
public import JSON
import Svix_Contracts_2
public import Svix_Types

extension Svix.Path {
    public struct EventTypeStep: Sendable {
        package let contract: SvixContracts.API
        package let eventTypeName: String
    }
}

extension Svix.Path {
    public func eventType(_ eventTypeName: String) -> Svix.Path.EventTypeStep { .init(contract: contract, eventTypeName: eventTypeName) }
}

extension Svix.Path.EventTypeStep {
    public func get() async throws(Svix.Failure) -> Svix.EventTypeOut { try await self.contract.eventType.get(eventTypeName: self.eventTypeName) }

    public func replace(
        description: String,
        descriptionTranslations: [String: String]? = nil,
        archived: Bool? = nil,
        deprecated: Bool? = nil,
        schemas: JSON? = nil,
        featureFlags: [String]? = nil,
        featureFlagsQuery: String? = nil,
        groupName: String? = nil
    ) async throws(Svix.Failure) -> Svix.EventTypeOut {
        try await self.contract.eventType.replace(
            eventTypeName: self.eventTypeName,
            SvixContracts2.EventType.Request.Replace(
                description: description,
                descriptionTranslations: descriptionTranslations,
                archived: archived,
                deprecated: deprecated,
                schemas: schemas,
                featureFlags: featureFlags,
                featureFlagsQuery: featureFlagsQuery,
                groupName: groupName
            )
        ).body
    }

    public func update(
        description: String? = nil,
        descriptionTranslations: [String: String]? = nil,
        archived: Bool? = nil,
        deprecated: Bool? = nil,
        schemas: JSON? = nil,
        featureFlags: [String]? = nil,
        featureFlagsQuery: String? = nil,
        groupName: String? = nil
    ) async throws(Svix.Failure) -> Svix.EventTypeOut {
        try await self.contract.eventType.update(
            eventTypeName: self.eventTypeName,
            SvixContracts2.EventType.Request.Update(
                description: description,
                descriptionTranslations: descriptionTranslations,
                archived: archived,
                deprecated: deprecated,
                schemas: schemas,
                featureFlags: featureFlags,
                featureFlagsQuery: featureFlagsQuery,
                groupName: groupName
            )
        )
    }

    public func delete(expunge: Bool? = nil) async throws(Svix.Failure) {
        try await self.contract.eventType.delete(eventTypeName: self.eventTypeName, SvixContracts2.EventType.Request.DeleteQuery(expunge: expunge))
    }

    public func replaceReply(
        description: String,
        descriptionTranslations: [String: String]? = nil,
        archived: Bool? = nil,
        deprecated: Bool? = nil,
        schemas: JSON? = nil,
        featureFlags: [String]? = nil,
        featureFlagsQuery: String? = nil,
        groupName: String? = nil
    ) async throws(Svix.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Svix.EventTypeOut> {
        try await self.contract.eventType.replace(
            eventTypeName: self.eventTypeName,
            SvixContracts2.EventType.Request.Replace(
                description: description,
                descriptionTranslations: descriptionTranslations,
                archived: archived,
                deprecated: deprecated,
                schemas: schemas,
                featureFlags: featureFlags,
                featureFlagsQuery: featureFlagsQuery,
                groupName: groupName
            )
        )
    }
}
