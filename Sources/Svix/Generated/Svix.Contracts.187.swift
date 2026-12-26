public import JSON
import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.DestinationStep {
    public struct Transformation: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let destinationId: String
    }
}

extension Svix.Path.AppStep.DestinationStep {
    public var transformation: Svix.Path.AppStep.DestinationStep.Transformation { .init(contract: contract, appId: appId, destinationId: destinationId) }
}

extension Svix.Path.AppStep.DestinationStep.Transformation {
    public func get() async throws(Svix.Failure) -> Svix.DestinationTransformationOut {
        try await self.contract.app.destination.transformation.get(appId: self.appId, destinationId: self.destinationId)
    }

    public func update(code: String? = nil) async throws(Svix.Failure) -> JSON {
        try await self.contract.app.destination.transformation.update(appId: self.appId, destinationId: self.destinationId, SvixContracts1.App.Destination.Transformation.Request.Update(code: code))
    }
}
