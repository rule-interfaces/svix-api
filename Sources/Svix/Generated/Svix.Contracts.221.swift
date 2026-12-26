public import HTTP
public import HTTP_Router_Reply
import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.ConnectorStep {
    public struct Options: Sendable {
        package let contract: SvixContracts.API
        package let connectorId: String
    }
}

extension Svix.Path.ConnectorStep {
    public var options: Svix.Path.ConnectorStep.Options { .init(contract: contract, connectorId: connectorId) }
}

extension Svix.Path.ConnectorStep.Options {
    public func get() async throws(Svix.Failure) -> Svix.ConnectorOptions? { try await self.contract.connector.options.get(connectorId: self.connectorId).body }

    public func replace(_ request: Svix.ConnectorOptions) async throws(Svix.Failure) -> Svix.ConnectorOptions {
        try await self.contract.connector.options.replace(connectorId: self.connectorId, request)
    }

    public func getReply() async throws(Svix.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Svix.ConnectorOptions?> {
        try await self.contract.connector.options.get(connectorId: self.connectorId)
    }
}
