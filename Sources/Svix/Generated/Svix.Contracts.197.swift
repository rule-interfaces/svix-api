import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.DestinationStep {
    public struct AttemptStep: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let destinationId: String
        package let attemptId: String
    }
}

extension Svix.Path.AppStep.DestinationStep {
    public func attempt(_ attemptId: String) -> Svix.Path.AppStep.DestinationStep.AttemptStep { .init(contract: contract, appId: appId, destinationId: destinationId, attemptId: attemptId) }
}

extension Svix.Path.AppStep.DestinationStep.AttemptStep {
    public func get() async throws(Svix.Failure) -> Svix.DestinationAttemptOut {
        try await self.contract.app.destination.attempt.get(appId: self.appId, destinationId: self.destinationId, attemptId: self.attemptId)
    }
}
