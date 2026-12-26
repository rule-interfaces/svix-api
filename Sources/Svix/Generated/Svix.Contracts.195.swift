import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.DestinationStep.PollingEndpoint {
    public struct Token: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let destinationId: String
    }
}

extension Svix.Path.AppStep.DestinationStep.PollingEndpoint {
    public var token: Svix.Path.AppStep.DestinationStep.PollingEndpoint.Token { .init(contract: contract, appId: appId, destinationId: destinationId) }
}

extension Svix.Path.AppStep.DestinationStep.PollingEndpoint.Token {
    public func get() async throws(Svix.Failure) -> Svix.ApiTokenOut { try await self.contract.app.destination.pollingEndpoint.token.get(appId: self.appId, destinationId: self.destinationId) }
}
