import Svix_Contracts_2
public import Svix_Types

extension Svix.Path {
    public struct Task: Sendable {
        package let contract: SvixContracts.API
        package let taskId: String
    }
}

extension Svix.Path {
    public func task(_ taskId: String) -> Svix.Path.Task { .init(contract: contract, taskId: taskId) }
}

extension Svix.Path.Task {
    public func get() async throws(Svix.Failure) -> Svix.BackgroundTaskOut { try await self.contract.backgroundTask.get(taskId: self.taskId) }
}
