extension Svix.Path {
    public struct Connector: Sendable {
        let contract: Svix.API
        public var simulate: Svix.Path.Connector.Simulate { .init(contract: contract) }
        public var oauth: Svix.Path.Connector.Oauth { .init(contract: contract) }
        public func get(
            limit: Int64? = nil,
            iterator: String? = nil,
            order: Svix.API.Connector.Request.GetQueryQuery.Order? = nil,
            productType: Svix.API.Connector.Request.GetQueryQuery.ProductType? = nil
        ) async throws(Svix.Failure) -> Svix.ListResponseConnectorOut {
            try await self.contract.connector.get(Svix.API.Connector.Request.GetQueryQuery(limit: limit, iterator: iterator, order: order, productType: productType))
        }
        public func create(_ headers: Svix.API.Connector.Request.CreateHeaders, _ request: Svix.API.Connector.Request.Create) async throws(Svix.Failure) -> Svix.ConnectorOut {
            try await self.contract.connector.create(headers, request)
        }

        public struct Simulate: Sendable {
            let contract: Svix.API
            public func create(
                _ headers: Svix.API.Connector.Simulate.Request.CreateHeaders,
                _ request: Svix.API.Connector.Simulate.Request.Create
            ) async throws(Svix.Failure) -> Svix.TransformationSimulateOut { try await self.contract.connector.simulate.create(headers, request) }
        }

        public struct Oauth: Sendable {
            let contract: Svix.API
            public var slack: Svix.Path.Connector.Oauth.Slack { .init(contract: contract) }
            public var discord: Svix.Path.Connector.Oauth.Discord { .init(contract: contract) }
            public var hubspot: Svix.Path.Connector.Oauth.Hubspot { .init(contract: contract) }

            public struct Slack: Sendable {
                let contract: Svix.API
                public func create(
                    _ headers: Svix.API.Connector.Oauth.Slack.Request.CreateHeaders,
                    _ request: Svix.API.Connector.Oauth.Slack.Request.Create
                ) async throws(Svix.Failure) -> Svix.IncomingWebhookPayloadOut { try await self.contract.connector.oauth.slack.create(headers, request) }
            }

            public struct Discord: Sendable {
                let contract: Svix.API
                public func create(
                    _ headers: Svix.API.Connector.Oauth.Discord.Request.CreateHeaders,
                    _ request: Svix.API.Connector.Oauth.Discord.Request.Create
                ) async throws(Svix.Failure) -> Svix.IncomingWebhookPayloadOut { try await self.contract.connector.oauth.discord.create(headers, request) }
            }

            public struct Hubspot: Sendable {
                let contract: Svix.API
                public func create(
                    _ headers: Svix.API.Connector.Oauth.Hubspot.Request.CreateHeaders,
                    _ request: Svix.API.Connector.Oauth.Hubspot.Request.Create
                ) async throws(Svix.Failure) -> Svix.OAuthPayloadOut { try await self.contract.connector.oauth.hubspot.create(headers, request) }
            }
        }
    }
}
