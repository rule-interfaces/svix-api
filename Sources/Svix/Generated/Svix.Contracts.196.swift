public import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.DestinationStep.PollingEndpoint.Token {
    public struct Rotate: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let destinationId: String
    }
}

extension Svix.Path.AppStep.DestinationStep.PollingEndpoint.Token {
    public var rotate: Svix.Path.AppStep.DestinationStep.PollingEndpoint.Token.Rotate { .init(contract: contract, appId: appId, destinationId: destinationId) }
}

extension Svix.Path.AppStep.DestinationStep.PollingEndpoint.Token.Rotate {
    public func create(
        _ headers: SvixContracts1.App.Destination.PollingEndpoint.Token.Rotate.Request.CreateHeaders,
        _ request: SvixContracts1.App.Destination.PollingEndpoint.Token.Rotate.Request.Create
    ) async throws(Svix.Failure) -> Svix.ApiTokenOut {
        try await self.contract.app.destination.pollingEndpoint.token.rotate.create(appId: self.appId, destinationId: self.destinationId, headers, request)
    }
}
