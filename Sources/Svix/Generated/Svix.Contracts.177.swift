extension Svix.Path {
    public struct BackgroundTask: Sendable {
        let contract: Svix.API
        public func get(
            status: Svix.API.BackgroundTask.Request.GetQueryQuery.Status? = nil,
            task: Svix.API.BackgroundTask.Request.GetQueryQuery.Task? = nil,
            limit: Int64? = nil,
            iterator: String? = nil,
            order: Svix.API.BackgroundTask.Request.GetQueryQuery.Order? = nil
        ) async throws(Svix.Failure) -> Svix.ListResponseBackgroundTaskOut {
            try await self.contract.backgroundTask.get(Svix.API.BackgroundTask.Request.GetQueryQuery(status: status, task: task, limit: limit, iterator: iterator, order: order))
        }
    }
}
