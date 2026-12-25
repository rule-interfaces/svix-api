extension Svix.Path {
    public struct Task: Sendable {
        let contract: Svix.API
        let taskId: String
        public func get() async throws(Svix.Failure) -> Svix.BackgroundTaskOut { try await self.contract.backgroundTask.get(taskId: self.taskId) }
    }
}
