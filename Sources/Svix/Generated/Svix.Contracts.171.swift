extension Svix.Path {
    public struct Auth: Sendable {
        let contract: Svix.API
        public var appPortalAccess: Svix.Path.Auth.AppPortalAccess { .init(contract: contract) }
        public var whoami: Svix.Path.Auth.Whoami { .init(contract: contract) }
        public var logout: Svix.Path.Auth.Logout { .init(contract: contract) }
        public var app: Svix.Path.Auth.App { .init(contract: contract) }
        public var orgGroupAdminToken: Svix.Path.Auth.OrgGroupAdminToken { .init(contract: contract) }
        public var dashboard: Svix.Path.Auth.Dashboard { .init(contract: contract) }
        public var streamPortalAccess: Svix.Path.Auth.StreamPortalAccess { .init(contract: contract) }
        public var streamLogout: Svix.Path.Auth.StreamLogout { .init(contract: contract) }
        public var stream: Svix.Path.Auth.Stream { .init(contract: contract) }
        public var oneTimeToken: Svix.Path.Auth.OneTimeToken { .init(contract: contract) }
        public func key(_ keyId: String) -> Svix.Path.Auth.Key { .init(contract: contract, keyId: keyId) }

        public struct AppPortalAccess: Sendable {
            let contract: Svix.API
            public func callAsFunction(_ appId: String) -> Svix.Path.Auth.AppPortalAccess.Item { .init(contract: contract, appId: appId) }

            public struct Item: Sendable {
                let contract: Svix.API
                let appId: String
                public func update(
                    _ headers: Svix.API.Auth.AppPortalAccess.Request.UpdateHeaders,
                    _ request: Svix.API.Auth.AppPortalAccess.Request.Update
                ) async throws(Svix.Failure) -> Svix.AppPortalAccessOut { try await self.contract.auth.appPortalAccess.update(appId: self.appId, headers, request) }
            }
        }

        public struct Whoami: Sendable {
            let contract: Svix.API
            public func get() async throws(Svix.Failure) -> Svix.WhoamiOut { try await self.contract.auth.whoami.get() }
        }

        public struct Logout: Sendable {
            let contract: Svix.API
            public func create(idempotencyKey: String? = nil) async throws(Svix.Failure) {
                try await self.contract.auth.logout.create(Svix.API.Auth.Logout.Request.CreateHeaders(idempotencyKey: idempotencyKey))
            }
        }

        public struct App: Sendable {
            let contract: Svix.API
            public func callAsFunction(_ appId: String) -> Svix.Path.Auth.App.Item { .init(contract: contract, appId: appId) }

            public struct Item: Sendable {
                let contract: Svix.API
                let appId: String
                public var poller: Svix.Path.Auth.App.Item.Poller { .init(contract: contract, appId: appId) }
                public var mcpToken: Svix.Path.Auth.App.Item.McpToken { .init(contract: contract, appId: appId) }
                public func endpoint(_ endpointId: String) -> Svix.Path.Auth.App.Item.Endpoint { .init(contract: contract, appId: appId, endpointId: endpointId) }
                public func token(_ tokenId: String) -> Svix.Path.Auth.App.Item.Token { .init(contract: contract, appId: appId, tokenId: tokenId) }
                public func expireAll(_ headers: Svix.API.Auth.App.Request.ExpireAllHeaders, _ request: Svix.API.Auth.App.Request.ExpireAll) async throws(Svix.Failure) {
                    try await self.contract.auth.app.expireAll(appId: self.appId, headers, request)
                }
                public func createMessageToken(
                    _ headers: Svix.API.Auth.App.Request.CreateMessageTokenHeaders,
                    _ request: Svix.API.Auth.App.Request.CreateMessageToken
                ) async throws(Svix.Failure) -> Svix.ApiTokenOut { try await self.contract.auth.app.createMessageToken(appId: self.appId, headers, request) }

                public struct Poller: Sendable {
                    let contract: Svix.API
                    let appId: String
                }

                public struct McpToken: Sendable {
                    let contract: Svix.API
                    let appId: String
                    public func get(
                        limit: Int64? = nil,
                        iterator: String? = nil,
                        order: Svix.API.Auth.App.McpToken.Request.GetQuery.Order? = nil
                    ) async throws(Svix.Failure) -> Svix.ListResponseMcpTokenOut {
                        try await self.contract.auth.app.mcpToken.get(appId: self.appId, Svix.API.Auth.App.McpToken.Request.GetQuery(limit: limit, iterator: iterator, order: order))
                    }
                    public func create(
                        _ headers: Svix.API.Auth.App.McpToken.Request.CreateHeaders,
                        _ request: Svix.API.Auth.App.McpToken.Request.Create
                    ) async throws(Svix.Failure) -> Svix.CreateMcpTokenOut { try await self.contract.auth.app.mcpToken.create(appId: self.appId, headers, request) }
                }

                public struct Endpoint: Sendable {
                    let contract: Svix.API
                    let appId: String
                    let endpointId: String
                    public var token: Svix.Path.Auth.App.Item.Endpoint.Token { .init(contract: contract, appId: appId, endpointId: endpointId) }

                    public struct Token: Sendable {
                        let contract: Svix.API
                        let appId: String
                        let endpointId: String
                        public var rotate: Svix.Path.Auth.App.Item.Endpoint.Token.Rotate { .init(contract: contract, appId: appId, endpointId: endpointId) }
                        public func get() async throws(Svix.Failure) -> Svix.ApiTokenOut { try await self.contract.auth.app.poller.token.get(appId: self.appId, endpointId: self.endpointId) }

                        public struct Rotate: Sendable {
                            let contract: Svix.API
                            let appId: String
                            let endpointId: String
                            public func create(
                                _ headers: Svix.API.Auth.App.Poller.Token.Rotate.Request.CreateHeaders,
                                _ request: Svix.API.Auth.App.Poller.Token.Rotate.Request.Create
                            ) async throws(Svix.Failure) -> Svix.ApiTokenOut {
                                try await self.contract.auth.app.poller.token.rotate.create(appId: self.appId, endpointId: self.endpointId, headers, request)
                            }
                        }
                    }
                }

                public struct Token: Sendable {
                    let contract: Svix.API
                    let appId: String
                    let tokenId: String
                    public func delete() async throws(Svix.Failure) { try await self.contract.auth.app.mcpToken.delete(appId: self.appId, tokenId: self.tokenId) }
                }
            }
        }

        public struct OrgGroupAdminToken: Sendable {
            let contract: Svix.API
            public func get(
                limit: Int64? = nil,
                iterator: String? = nil,
                order: Svix.API.Auth.OrgGroupAdminToken.Request.GetQuery.Order? = nil
            ) async throws(Svix.Failure) -> Svix.ListResponseGlobalApiTokenCensoredOut {
                try await self.contract.auth.orgGroupAdminToken.get(Svix.API.Auth.OrgGroupAdminToken.Request.GetQuery(limit: limit, iterator: iterator, order: order))
            }
            public func create(
                _ headers: Svix.API.Auth.OrgGroupAdminToken.Request.CreateHeaders,
                _ request: Svix.API.Auth.OrgGroupAdminToken.Request.Create
            ) async throws(Svix.Failure) -> Svix.ApiTokenOut { try await self.contract.auth.orgGroupAdminToken.create(headers, request) }
        }

        public struct Dashboard: Sendable {
            let contract: Svix.API
            public var mcpToken: Svix.Path.Auth.Dashboard.McpToken { .init(contract: contract) }
            public var mcpOauth: Svix.Path.Auth.Dashboard.McpOauth { .init(contract: contract) }
            public func token(_ tokenId: String) -> Svix.Path.Auth.Dashboard.Token { .init(contract: contract, tokenId: tokenId) }

            public struct McpToken: Sendable {
                let contract: Svix.API
                public func get(
                    limit: Int64? = nil,
                    iterator: String? = nil,
                    order: Svix.API.Auth.Dashboard.McpToken.Request.GetQuery.Order? = nil
                ) async throws(Svix.Failure) -> Svix.ListResponseMcpTokenOut {
                    try await self.contract.auth.dashboard.mcpToken.get(Svix.API.Auth.Dashboard.McpToken.Request.GetQuery(limit: limit, iterator: iterator, order: order))
                }
                public func create(
                    _ headers: Svix.API.Auth.Dashboard.McpToken.Request.CreateHeaders,
                    _ request: Svix.API.Auth.Dashboard.McpToken.Request.Create
                ) async throws(Svix.Failure) -> Svix.CreateMcpTokenOut { try await self.contract.auth.dashboard.mcpToken.create(headers, request) }
            }

            public struct McpOauth: Sendable {
                let contract: Svix.API
                public var client: Svix.Path.Auth.Dashboard.McpOauth.Client { .init(contract: contract) }
                public var consent: Svix.Path.Auth.Dashboard.McpOauth.Consent { .init(contract: contract) }
                public var grant: Svix.Path.Auth.Dashboard.McpOauth.Grant { .init(contract: contract) }
                public func client(_ clientId: String) -> Svix.Path.Auth.Dashboard.McpOauth.ClientStep { .init(contract: contract, clientId: clientId) }
                public func grant(_ grantId: String) -> Svix.Path.Auth.Dashboard.McpOauth.GrantStep { .init(contract: contract, grantId: grantId) }

                public struct Client: Sendable {
                    let contract: Svix.API
                }

                public struct Consent: Sendable {
                    let contract: Svix.API
                    public func create(
                        _ headers: Svix.API.Auth.Dashboard.McpOauth.Consent.Request.CreateHeaders,
                        _ request: Svix.API.Auth.Dashboard.McpOauth.Consent.Request.Create
                    ) async throws(Svix.Failure) -> Svix.McpOAuthConsentOut { try await self.contract.auth.dashboard.mcpOauth.consent.create(headers, request) }
                }

                public struct Grant: Sendable {
                    let contract: Svix.API
                    public func get(
                        limit: Int64? = nil,
                        iterator: String? = nil,
                        order: Svix.API.Auth.Dashboard.McpOauth.Grant.Request.GetQuery.Order? = nil
                    ) async throws(Svix.Failure) -> Svix.ListResponseMcpOAuthGrantOut {
                        try await self.contract.auth.dashboard.mcpOauth.grant.get(Svix.API.Auth.Dashboard.McpOauth.Grant.Request.GetQuery(limit: limit, iterator: iterator, order: order))
                    }
                }

                public struct ClientStep: Sendable {
                    let contract: Svix.API
                    let clientId: String
                    public func get() async throws(Svix.Failure) -> Svix.McpOAuthClientOut { try await self.contract.auth.dashboard.mcpOauth.client.get(clientId: self.clientId) }
                }

                public struct GrantStep: Sendable {
                    let contract: Svix.API
                    let grantId: String
                    public func delete() async throws(Svix.Failure) { try await self.contract.auth.dashboard.mcpOauth.grant.delete(grantId: self.grantId) }
                }
            }

            public struct Token: Sendable {
                let contract: Svix.API
                let tokenId: String
                public func delete() async throws(Svix.Failure) { try await self.contract.auth.dashboard.mcpToken.delete(tokenId: self.tokenId) }
            }
        }

        public struct StreamPortalAccess: Sendable {
            let contract: Svix.API
            public func callAsFunction(_ streamId: String) -> Svix.Path.Auth.StreamPortalAccess.Item { .init(contract: contract, streamId: streamId) }

            public struct Item: Sendable {
                let contract: Svix.API
                let streamId: String
                public func update(
                    _ headers: Svix.API.Auth.StreamPortalAccess.Request.UpdateHeaders,
                    _ request: Svix.API.Auth.StreamPortalAccess.Request.Update
                ) async throws(Svix.Failure) -> Svix.AppPortalAccessOut { try await self.contract.auth.streamPortalAccess.update(streamId: self.streamId, headers, request) }
            }
        }

        public struct StreamLogout: Sendable {
            let contract: Svix.API
            public func create(idempotencyKey: String? = nil) async throws(Svix.Failure) {
                try await self.contract.auth.streamLogout.create(Svix.API.Auth.StreamLogout.Request.CreateHeaders(idempotencyKey: idempotencyKey))
            }
        }

        public struct Stream: Sendable {
            let contract: Svix.API
            public func callAsFunction(_ streamId: String) -> Svix.Path.Auth.Stream.Item { .init(contract: contract, streamId: streamId) }

            public struct Item: Sendable {
                let contract: Svix.API
                let streamId: String
                public var sink: Svix.Path.Auth.Stream.Item.Sink { .init(contract: contract, streamId: streamId) }
                public func sink(_ sinkId: String) -> Svix.Path.Auth.Stream.Item.SinkStep { .init(contract: contract, streamId: streamId, sinkId: sinkId) }
                public func expireAll(_ headers: Svix.API.Auth.Stream.Request.ExpireAllHeaders, _ request: Svix.API.Auth.Stream.Request.ExpireAll) async throws(Svix.Failure) {
                    try await self.contract.auth.stream.expireAll(streamId: self.streamId, headers, request)
                }

                public struct Sink: Sendable {
                    let contract: Svix.API
                    let streamId: String
                }

                public struct SinkStep: Sendable {
                    let contract: Svix.API
                    let streamId: String
                    let sinkId: String
                    public var poller: Svix.Path.Auth.Stream.Item.SinkStep.Poller { .init(contract: contract, streamId: streamId, sinkId: sinkId) }

                    public struct Poller: Sendable {
                        let contract: Svix.API
                        let streamId: String
                        let sinkId: String
                        public var token: Svix.Path.Auth.Stream.Item.SinkStep.Poller.Token { .init(contract: contract, streamId: streamId, sinkId: sinkId) }

                        public struct Token: Sendable {
                            let contract: Svix.API
                            let streamId: String
                            let sinkId: String
                            public var rotate: Svix.Path.Auth.Stream.Item.SinkStep.Poller.Token.Rotate { .init(contract: contract, streamId: streamId, sinkId: sinkId) }
                            public func get() async throws(Svix.Failure) -> Svix.ApiTokenOut { try await self.contract.auth.stream.sink.poller.token.get(streamId: self.streamId, sinkId: self.sinkId) }

                            public struct Rotate: Sendable {
                                let contract: Svix.API
                                let streamId: String
                                let sinkId: String
                                public func create(
                                    _ headers: Svix.API.Auth.Stream.Sink.Poller.Token.Rotate.Request.CreateHeaders,
                                    _ request: Svix.API.Auth.Stream.Sink.Poller.Token.Rotate.Request.Create
                                ) async throws(Svix.Failure) -> Svix.ApiTokenOut {
                                    try await self.contract.auth.stream.sink.poller.token.rotate.create(streamId: self.streamId, sinkId: self.sinkId, headers, request)
                                }
                            }
                        }
                    }
                }
            }
        }

        public struct OneTimeToken: Sendable {
            let contract: Svix.API
            public var exchange: Svix.Path.Auth.OneTimeToken.Exchange { .init(contract: contract) }
            public var finalize: Svix.Path.Auth.OneTimeToken.Finalize { .init(contract: contract) }
            public func create(_ headers: Svix.API.Auth.OneTimeToken.Request.CreateHeaders, _ request: Svix.API.Auth.OneTimeToken.Request.Create) async throws(Svix.Failure) -> Svix.OneTimeTokenOut {
                try await self.contract.auth.oneTimeToken.create(headers, request)
            }

            public struct Exchange: Sendable {
                let contract: Svix.API
                public func create(
                    _ headers: Svix.API.Auth.OneTimeToken.Exchange.Request.CreateHeaders,
                    _ request: Svix.API.Auth.OneTimeToken.Exchange.Request.Create
                ) async throws(Svix.Failure) -> Svix.OneTimeTokenOut { try await self.contract.auth.oneTimeToken.exchange.create(headers, request) }
            }

            public struct Finalize: Sendable {
                let contract: Svix.API
                public func create(_ headers: Svix.API.Auth.OneTimeToken.Finalize.Request.CreateHeaders, _ request: Svix.API.Auth.OneTimeToken.Finalize.Request.Create) async throws(Svix.Failure) {
                    try await self.contract.auth.oneTimeToken.finalize.create(headers, request)
                }
            }
        }

        public struct Key: Sendable {
            let contract: Svix.API
            let keyId: String
            public func replace(name: String) async throws(Svix.Failure) -> Svix.GlobalApiTokenCensoredOut {
                try await self.contract.auth.orgGroupAdminToken.replace(keyId: self.keyId, Svix.API.Auth.OrgGroupAdminToken.Request.Replace(name: name))
            }
            public func expire(_ headers: Svix.API.Auth.OrgGroupAdminToken.Request.ExpireHeaders, _ request: Svix.API.Auth.OrgGroupAdminToken.Request.Expire) async throws(Svix.Failure) {
                try await self.contract.auth.orgGroupAdminToken.expire(keyId: self.keyId, headers, request)
            }
        }
    }
}
