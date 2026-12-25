extension Svix.Path {
    public struct Events: Sendable {
        let contract: Svix.API
        public func get(limit: Int64? = nil, iterator: String? = nil, eventTypes: [String]? = nil, channels: [String]? = nil, after: String? = nil) async throws(Svix.Failure) -> Svix.MessageEventsOut
        { try await self.contract.events.get(Svix.API.Events.Request.GetQuery(limit: limit, iterator: iterator, eventTypes: eventTypes, channels: channels, after: after)) }
    }
}
