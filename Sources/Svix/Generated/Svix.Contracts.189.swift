extension Svix.Path {
    public struct ConnectorStep: Sendable {
        let contract: Svix.API
        let connectorId: String
        public var options: Svix.Path.ConnectorStep.Options { .init(contract: contract, connectorId: connectorId) }
        public func get() async throws(Svix.Failure) -> Svix.ConnectorOut { try await self.contract.connector.get(connectorId: self.connectorId) }
        public func replace(
            transformation: String,
            name: String? = nil,
            logo: String? = nil,
            description: String? = nil,
            kind: Svix.API.Connector.Request.Replace.Kind? = nil,
            instructions: String? = nil,
            allowedEventTypes: [String]? = nil,
            featureFlags: [String]? = nil
        ) async throws(Svix.Failure) -> Svix.ConnectorOut {
            try await self.contract.connector.replace(
                connectorId: self.connectorId,
                Svix.API.Connector.Request.Replace(
                    transformation: transformation,
                    name: name,
                    logo: logo,
                    description: description,
                    kind: kind,
                    instructions: instructions,
                    allowedEventTypes: allowedEventTypes,
                    featureFlags: featureFlags
                )
            )
        }
        public func update(
            name: String? = nil,
            logo: String? = nil,
            description: String? = nil,
            kind: Svix.API.Connector.Request.Update.Kind? = nil,
            instructions: String? = nil,
            allowedEventTypes: [String]? = nil,
            transformation: String? = nil,
            featureFlags: [String]? = nil
        ) async throws(Svix.Failure) -> Svix.ConnectorOut {
            try await self.contract.connector.update(
                connectorId: self.connectorId,
                Svix.API.Connector.Request.Update(
                    name: name,
                    logo: logo,
                    description: description,
                    kind: kind,
                    instructions: instructions,
                    allowedEventTypes: allowedEventTypes,
                    transformation: transformation,
                    featureFlags: featureFlags
                )
            )
        }
        public func delete() async throws(Svix.Failure) { try await self.contract.connector.delete(connectorId: self.connectorId) }

        public struct Options: Sendable {
            let contract: Svix.API
            let connectorId: String
            public func get() async throws(Svix.Failure) -> Svix.ConnectorOptions { try await self.contract.connector.options.get(connectorId: self.connectorId) }
            public func replace(_ request: Svix.ConnectorOptions) async throws(Svix.Failure) -> Svix.ConnectorOptions {
                try await self.contract.connector.options.replace(connectorId: self.connectorId, request)
            }
        }
    }
}
