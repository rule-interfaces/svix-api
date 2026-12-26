import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.DestinationStep {
    public struct LastAckedEvent: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let destinationId: String
    }
}

extension Svix.Path.AppStep.DestinationStep {
    public var lastAckedEvent: Svix.Path.AppStep.DestinationStep.LastAckedEvent { .init(contract: contract, appId: appId, destinationId: destinationId) }
}

extension Svix.Path.AppStep.DestinationStep.LastAckedEvent {
    public func get() async throws(Svix.Failure) -> Svix.EventOut { try await self.contract.app.destination.lastAckedEvent.get(appId: self.appId, destinationId: self.destinationId) }
}
