public import JSON

extension Svix.Path {
    public struct EventTypeStep: Sendable {
        let contract: Svix.API
        let eventTypeName: String
        public var retrySchedule: Svix.Path.EventTypeStep.RetrySchedule { .init(contract: contract, eventTypeName: eventTypeName) }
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
                Svix.API.EventType.Request.Replace(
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
                Svix.API.EventType.Request.Update(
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
            try await self.contract.eventType.delete(eventTypeName: self.eventTypeName, Svix.API.EventType.Request.DeleteQuery(expunge: expunge))
        }

        public struct RetrySchedule: Sendable {
            let contract: Svix.API
            let eventTypeName: String
            public func get() async throws(Svix.Failure) -> Svix.RetryScheduleInOut { try await self.contract.eventType.retrySchedule.get(eventTypeName: self.eventTypeName) }
            public func replace(retrySchedule: [Svix.Duration]? = nil) async throws(Svix.Failure) -> Svix.RetryScheduleInOut {
                try await self.contract.eventType.retrySchedule.replace(eventTypeName: self.eventTypeName, Svix.API.EventType.RetrySchedule.Request.Replace(retrySchedule: retrySchedule))
            }
        }
    }
}
