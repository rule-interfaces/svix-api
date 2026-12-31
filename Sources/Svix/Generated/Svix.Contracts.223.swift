public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import Svix_Contracts_2

extension Svix.Path {
    public struct ConnectorStep: Sendable {
        package let contract: SvixContracts.API
        package let connectorId: String
    }
}

extension Svix.Path {
    public func connector(_ connectorId: String) -> Svix.Path.ConnectorStep { .init(contract: contract, connectorId: connectorId) }
}

extension Svix.Path.ConnectorStep {
    public func get() async throws(Svix.Failure) -> Svix.ConnectorOut { try await self.contract.connector.get(connectorId: self.connectorId) }

    public func replace(
        transformation: String,
        name: String? = nil,
        logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        description: String? = nil,
        kind: SvixContracts2.Connector.Request.Replace.Kind? = nil,
        instructions: String? = nil,
        allowedEventTypes: [String]? = nil,
        featureFlags: [String]? = nil,
        featureFlagsQuery: String? = nil
    ) async throws(Svix.Failure) -> Svix.ConnectorOut {
        try await self.contract.connector.replace(
            connectorId: self.connectorId,
            SvixContracts2.Connector.Request.Replace(
                transformation: transformation,
                name: name,
                logo: logo,
                description: description,
                kind: kind,
                instructions: instructions,
                allowedEventTypes: allowedEventTypes,
                featureFlags: featureFlags,
                featureFlagsQuery: featureFlagsQuery
            )
        ).body
    }

    public func update(
        name: String? = nil,
        logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        description: String? = nil,
        kind: SvixContracts2.Connector.Request.Update.Kind? = nil,
        instructions: String? = nil,
        allowedEventTypes: [String]? = nil,
        transformation: String? = nil,
        featureFlags: [String]? = nil,
        featureFlagsQuery: String? = nil
    ) async throws(Svix.Failure) -> Svix.ConnectorOut {
        try await self.contract.connector.update(
            connectorId: self.connectorId,
            SvixContracts2.Connector.Request.Update(
                name: name,
                logo: logo,
                description: description,
                kind: kind,
                instructions: instructions,
                allowedEventTypes: allowedEventTypes,
                transformation: transformation,
                featureFlags: featureFlags,
                featureFlagsQuery: featureFlagsQuery
            )
        )
    }

    public func delete() async throws(Svix.Failure) { try await self.contract.connector.delete(connectorId: self.connectorId) }

    public func replaceReply(
        transformation: String,
        name: String? = nil,
        logo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        description: String? = nil,
        kind: SvixContracts2.Connector.Request.Replace.Kind? = nil,
        instructions: String? = nil,
        allowedEventTypes: [String]? = nil,
        featureFlags: [String]? = nil,
        featureFlagsQuery: String? = nil
    ) async throws(Svix.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Svix.ConnectorOut> {
        try await self.contract.connector.replace(
            connectorId: self.connectorId,
            SvixContracts2.Connector.Request.Replace(
                transformation: transformation,
                name: name,
                logo: logo,
                description: description,
                kind: kind,
                instructions: instructions,
                allowedEventTypes: allowedEventTypes,
                featureFlags: featureFlags,
                featureFlagsQuery: featureFlagsQuery
            )
        )
    }
}
