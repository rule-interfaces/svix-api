public import Svix_Contracts_2
public import Svix_Types

extension Svix.Path {
    public struct BackgroundTask: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path {
    public var backgroundTask: Svix.Path.BackgroundTask { .init(contract: contract) }
}

extension Svix.Path.BackgroundTask {
    public func get(
        status: SvixContracts2.BackgroundTask.Request.GetQuery.Status? = nil,
        task: SvixContracts2.BackgroundTask.Request.GetQuery.Task? = nil,
        limit: UInt64? = nil,
        iterator: String? = nil,
        order: SvixContracts2.BackgroundTask.Request.GetQuery.Order? = nil
    ) async throws(Svix.Failure) -> Svix.ListResponseBackgroundTaskOut {
        try await self.contract.backgroundTask.get(SvixContracts2.BackgroundTask.Request.GetQuery(status: status, task: task, limit: limit, iterator: iterator, order: order))
    }
}
