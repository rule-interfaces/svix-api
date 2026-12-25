extension Svix.Path {
    public struct Health: Sendable {
        let contract: Svix.API
        public func get() async throws(Svix.Failure) { try await self.contract.health.get() }
    }
}
