public import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.EndpointStep.Msg {
    public struct TestAttempt: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let endpointId: String
    }
}

extension Svix.Path.AppStep.EndpointStep.Msg {
    public var testAttempt: Svix.Path.AppStep.EndpointStep.Msg.TestAttempt { .init(contract: contract, appId: appId, endpointId: endpointId) }
}

extension Svix.Path.AppStep.EndpointStep.Msg.TestAttempt {
    public func create(
        _ headers: SvixContracts1.App.Endpoint.Msg.TestAttempt.Request.CreateHeaders,
        _ request: SvixContracts1.App.Endpoint.Msg.TestAttempt.Request.Create
    ) async throws(Svix.Failure) -> Svix.MessageAttemptOut {
        try await self.contract.app.endpoint.msg.testAttempt.create(appId: self.appId, endpointId: self.endpointId, headers, request)
    }
}
