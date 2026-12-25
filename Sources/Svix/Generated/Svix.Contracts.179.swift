extension Svix.Path {
    public struct OperationalWebhook: Sendable {
        let contract: Svix.API
        public var endpoint: Svix.Path.OperationalWebhook.Endpoint { .init(contract: contract) }
        public func endpoint(_ endpointId: String) -> Svix.Path.OperationalWebhook.EndpointStep { .init(contract: contract, endpointId: endpointId) }

        public struct Endpoint: Sendable {
            let contract: Svix.API
            public func get(
                limit: Int64? = nil,
                iterator: String? = nil,
                order: Svix.API.OperationalWebhook.Endpoint.Request.GetQueryQuery.Order? = nil
            ) async throws(Svix.Failure) -> Svix.ListResponseOperationalWebhookEndpointOut {
                try await self.contract.operationalWebhook.endpoint.get(Svix.API.OperationalWebhook.Endpoint.Request.GetQueryQuery(limit: limit, iterator: iterator, order: order))
            }
            public func create(
                _ headers: Svix.API.OperationalWebhook.Endpoint.Request.CreateHeaders,
                _ request: Svix.API.OperationalWebhook.Endpoint.Request.Create
            ) async throws(Svix.Failure) -> Svix.OperationalWebhookEndpointOut { try await self.contract.operationalWebhook.endpoint.create(headers, request) }
        }

        public struct EndpointStep: Sendable {
            let contract: Svix.API
            let endpointId: String
            public var secret: Svix.Path.OperationalWebhook.EndpointStep.Secret { .init(contract: contract, endpointId: endpointId) }
            public var headers: Svix.Path.OperationalWebhook.EndpointStep.Headers { .init(contract: contract, endpointId: endpointId) }
            public func get() async throws(Svix.Failure) -> Svix.OperationalWebhookEndpointOut { try await self.contract.operationalWebhook.endpoint.get(endpointId: self.endpointId) }
            public func replace(
                url: String,
                description: String? = nil,
                throttleRate: Int64? = nil,
                uid: String? = nil,
                disabled: Bool? = nil,
                eventTypes: [String]? = nil,
                metadata: [String: String]? = nil
            ) async throws(Svix.Failure) -> Svix.OperationalWebhookEndpointOut {
                try await self.contract.operationalWebhook.endpoint.replace(
                    endpointId: self.endpointId,
                    Svix.API.OperationalWebhook.Endpoint.Request.Replace(
                        url: url,
                        description: description,
                        throttleRate: throttleRate,
                        uid: uid,
                        disabled: disabled,
                        eventTypes: eventTypes,
                        metadata: metadata
                    )
                )
            }
            public func delete() async throws(Svix.Failure) { try await self.contract.operationalWebhook.endpoint.delete(endpointId: self.endpointId) }

            public struct Secret: Sendable {
                let contract: Svix.API
                let endpointId: String
                public var rotate: Svix.Path.OperationalWebhook.EndpointStep.Secret.Rotate { .init(contract: contract, endpointId: endpointId) }
                public func get() async throws(Svix.Failure) -> Svix.OperationalWebhookEndpointSecretOut { try await self.contract.operationalWebhook.endpoint.secret.get(endpointId: self.endpointId) }

                public struct Rotate: Sendable {
                    let contract: Svix.API
                    let endpointId: String
                    public func create(
                        _ headers: Svix.API.OperationalWebhook.Endpoint.Secret.Rotate.Request.CreateHeaders,
                        _ request: Svix.API.OperationalWebhook.Endpoint.Secret.Rotate.Request.Create
                    ) async throws(Svix.Failure) { try await self.contract.operationalWebhook.endpoint.secret.rotate.create(endpointId: self.endpointId, headers, request) }
                }
            }

            public struct Headers: Sendable {
                let contract: Svix.API
                let endpointId: String
                public func get() async throws(Svix.Failure) -> Svix.OperationalWebhookEndpointHeadersOut {
                    try await self.contract.operationalWebhook.endpoint.headers.get(endpointId: self.endpointId)
                }
                public func replace(headers: [String: String]) async throws(Svix.Failure) {
                    try await self.contract.operationalWebhook.endpoint.headers.replace(endpointId: self.endpointId, Svix.API.OperationalWebhook.Endpoint.Headers.Request.Replace(headers: headers))
                }
            }
        }
    }
}
