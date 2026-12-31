import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.DestinationStep {
    public struct Headers: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let destinationId: String
    }
}

extension Svix.Path.AppStep.DestinationStep {
    public var headers: Svix.Path.AppStep.DestinationStep.Headers { .init(contract: contract, appId: appId, destinationId: destinationId) }
}

extension Svix.Path.AppStep.DestinationStep.Headers {
    public func get() async throws(Svix.Failure) -> Svix.EndpointHeadersOut { try await self.contract.app.destination.headers.get(appId: self.appId, destinationId: self.destinationId) }

    public func update(headers: [String: String?]) async throws(Svix.Failure) -> Svix.EndpointHeadersOut {
        try await self.contract.app.destination.headers.update(appId: self.appId, destinationId: self.destinationId, SvixContracts1.App.Destination.Headers.Request.Update(headers: headers))
    }
}
