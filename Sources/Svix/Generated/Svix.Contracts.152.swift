public import HTTP
public import HTTP_Router_Reply
import Svix_Contracts_1
public import Svix_Types

extension Svix.Path.AppStep.EndpointStep {
    public struct Connector: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let endpointId: String
    }
}

extension Svix.Path.AppStep.EndpointStep {
    public var connector: Svix.Path.AppStep.EndpointStep.Connector { .init(contract: contract, appId: appId, endpointId: endpointId) }
}

extension Svix.Path.AppStep.EndpointStep.Connector {
    public func get() async throws(Svix.Failure) -> Svix.ConnectorOut? { try await self.contract.app.endpoint.connector.get(appId: self.appId, endpointId: self.endpointId).body }

    public func getReply() async throws(Svix.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Svix.ConnectorOut?> {
        try await self.contract.app.endpoint.connector.get(appId: self.appId, endpointId: self.endpointId)
    }
}
