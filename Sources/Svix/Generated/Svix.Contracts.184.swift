extension Svix.Path {
    public struct Ingest: Sendable {
        let contract: Svix.API
        public var source: Svix.Path.Ingest.Source { .init(contract: contract) }
        public func source(_ sourceId: String) -> Svix.Path.Ingest.SourceStep { .init(contract: contract, sourceId: sourceId) }

        public struct Source: Sendable {
            let contract: Svix.API
            public func get(
                limit: Int64? = nil,
                iterator: String? = nil,
                order: Svix.API.Ingest.Source.Request.GetQueryQuery.Order? = nil
            ) async throws(Svix.Failure) -> Svix.ListResponseIngestSourceOut {
                try await self.contract.ingest.source.get(Svix.API.Ingest.Source.Request.GetQueryQuery(limit: limit, iterator: iterator, order: order))
            }
            public func create(_ headers: Svix.API.Ingest.Source.Request.CreateHeaders, _ request: Svix.API.Ingest.Source.Request.Create) async throws(Svix.Failure) -> Svix.IngestSourceOut {
                try await self.contract.ingest.source.create(headers, request)
            }
        }

        public struct SourceStep: Sendable {
            let contract: Svix.API
            let sourceId: String
            public var token: Svix.Path.Ingest.SourceStep.Token { .init(contract: contract, sourceId: sourceId) }
            public var log: Svix.Path.Ingest.SourceStep.Log { .init(contract: contract, sourceId: sourceId) }
            public var endpoint: Svix.Path.Ingest.SourceStep.Endpoint { .init(contract: contract, sourceId: sourceId) }
            public func endpoint(_ endpointId: String) -> Svix.Path.Ingest.SourceStep.EndpointStep { .init(contract: contract, sourceId: sourceId, endpointId: endpointId) }
            public func get() async throws(Svix.Failure) -> Svix.IngestSourceOut { try await self.contract.ingest.source.get(sourceId: self.sourceId) }
            public func replace(name: String, uid: String? = nil, metadata: [String: String]? = nil) async throws(Svix.Failure) -> Svix.IngestSourceOut {
                try await self.contract.ingest.source.replace(sourceId: self.sourceId, Svix.API.Ingest.Source.Request.Replace(name: name, uid: uid, metadata: metadata))
            }
            public func update(name: String? = nil, uid: String? = nil, metadata: [String: String]? = nil) async throws(Svix.Failure) -> Svix.IngestSourceOut {
                try await self.contract.ingest.source.update(sourceId: self.sourceId, Svix.API.Ingest.Source.Request.Update(name: name, uid: uid, metadata: metadata))
            }
            public func delete() async throws(Svix.Failure) { try await self.contract.ingest.source.delete(sourceId: self.sourceId) }
            public func dashboard(_ headers: Svix.API.Ingest.Source.Request.DashboardHeaders, _ request: Svix.API.Ingest.Source.Request.Dashboard) async throws(Svix.Failure) -> Svix.AppPortalAccessOut
            { try await self.contract.ingest.source.dashboard(sourceId: self.sourceId, headers, request) }

            public struct Token: Sendable {
                let contract: Svix.API
                let sourceId: String
                public var rotate: Svix.Path.Ingest.SourceStep.Token.Rotate { .init(contract: contract, sourceId: sourceId) }

                public struct Rotate: Sendable {
                    let contract: Svix.API
                    let sourceId: String
                    public func create(
                        _ headers: Svix.API.Ingest.Source.Token.Rotate.Request.CreateHeaders,
                        _ request: Svix.API.Ingest.Source.Token.Rotate.Request.Create
                    ) async throws(Svix.Failure) -> Svix.RotateTokenOut { try await self.contract.ingest.source.token.rotate.create(sourceId: self.sourceId, headers, request) }
                }
            }

            public struct Log: Sendable {
                let contract: Svix.API
                let sourceId: String
                public func get(
                    limit: Int64? = nil,
                    iterator: String? = nil,
                    order: Svix.API.Ingest.Source.Log.Request.GetQuery.Order? = nil
                ) async throws(Svix.Failure) -> Svix.ListResponseIngestLogOut {
                    try await self.contract.ingest.source.log.get(sourceId: self.sourceId, Svix.API.Ingest.Source.Log.Request.GetQuery(limit: limit, iterator: iterator, order: order))
                }
            }

            public struct Endpoint: Sendable {
                let contract: Svix.API
                let sourceId: String
                public func get(
                    limit: Int64? = nil,
                    iterator: String? = nil,
                    order: Svix.API.Ingest.Source.Endpoint.Request.GetSourceIdQueryQuery.Order? = nil
                ) async throws(Svix.Failure) -> Svix.ListResponseIngestEndpointOut {
                    try await self.contract.ingest.source.endpoint.get(
                        sourceId: self.sourceId,
                        Svix.API.Ingest.Source.Endpoint.Request.GetSourceIdQueryQuery(limit: limit, iterator: iterator, order: order)
                    )
                }
                public func create(
                    _ headers: Svix.API.Ingest.Source.Endpoint.Request.CreateHeaders,
                    _ request: Svix.API.Ingest.Source.Endpoint.Request.Create
                ) async throws(Svix.Failure) -> Svix.IngestEndpointOut { try await self.contract.ingest.source.endpoint.create(sourceId: self.sourceId, headers, request) }
            }

            public struct EndpointStep: Sendable {
                let contract: Svix.API
                let sourceId: String
                let endpointId: String
                public var secret: Svix.Path.Ingest.SourceStep.EndpointStep.Secret { .init(contract: contract, sourceId: sourceId, endpointId: endpointId) }
                public var headers: Svix.Path.Ingest.SourceStep.EndpointStep.Headers { .init(contract: contract, sourceId: sourceId, endpointId: endpointId) }
                public var transformation: Svix.Path.Ingest.SourceStep.EndpointStep.Transformation { .init(contract: contract, sourceId: sourceId, endpointId: endpointId) }
                public func get() async throws(Svix.Failure) -> Svix.IngestEndpointOut { try await self.contract.ingest.source.endpoint.get(sourceId: self.sourceId, endpointId: self.endpointId) }
                public func replace(
                    url: String,
                    description: String? = nil,
                    throttleRate: Int64? = nil,
                    uid: String? = nil,
                    disabled: Bool? = nil,
                    metadata: [String: String]? = nil
                ) async throws(Svix.Failure) -> Svix.IngestEndpointOut {
                    try await self.contract.ingest.source.endpoint.replace(
                        sourceId: self.sourceId,
                        endpointId: self.endpointId,
                        Svix.API.Ingest.Source.Endpoint.Request.Replace(url: url, description: description, throttleRate: throttleRate, uid: uid, disabled: disabled, metadata: metadata)
                    )
                }
                public func delete() async throws(Svix.Failure) { try await self.contract.ingest.source.endpoint.delete(sourceId: self.sourceId, endpointId: self.endpointId) }

                public struct Secret: Sendable {
                    let contract: Svix.API
                    let sourceId: String
                    let endpointId: String
                    public var rotate: Svix.Path.Ingest.SourceStep.EndpointStep.Secret.Rotate { .init(contract: contract, sourceId: sourceId, endpointId: endpointId) }
                    public func get() async throws(Svix.Failure) -> Svix.IngestEndpointSecretOut {
                        try await self.contract.ingest.source.endpoint.secret.get(sourceId: self.sourceId, endpointId: self.endpointId)
                    }

                    public struct Rotate: Sendable {
                        let contract: Svix.API
                        let sourceId: String
                        let endpointId: String
                        public func create(
                            _ headers: Svix.API.Ingest.Source.Endpoint.Secret.Rotate.Request.CreateHeaders,
                            _ request: Svix.API.Ingest.Source.Endpoint.Secret.Rotate.Request.Create
                        ) async throws(Svix.Failure) { try await self.contract.ingest.source.endpoint.secret.rotate.create(sourceId: self.sourceId, endpointId: self.endpointId, headers, request) }
                    }
                }

                public struct Headers: Sendable {
                    let contract: Svix.API
                    let sourceId: String
                    let endpointId: String
                    public func get() async throws(Svix.Failure) -> Svix.IngestEndpointHeadersOut {
                        try await self.contract.ingest.source.endpoint.headers.get(sourceId: self.sourceId, endpointId: self.endpointId)
                    }
                    public func replace(headers: [String: String]) async throws(Svix.Failure) {
                        try await self.contract.ingest.source.endpoint.headers.replace(
                            sourceId: self.sourceId,
                            endpointId: self.endpointId,
                            Svix.API.Ingest.Source.Endpoint.Headers.Request.Replace(headers: headers)
                        )
                    }
                }

                public struct Transformation: Sendable {
                    let contract: Svix.API
                    let sourceId: String
                    let endpointId: String
                    public func get() async throws(Svix.Failure) -> Svix.IngestEndpointTransformationOut {
                        try await self.contract.ingest.source.endpoint.transformation.get(sourceId: self.sourceId, endpointId: self.endpointId)
                    }
                    public func update(code: String? = nil, enabled: Bool? = nil, variables: [String: String]? = nil) async throws(Svix.Failure) {
                        try await self.contract.ingest.source.endpoint.transformation.update(
                            sourceId: self.sourceId,
                            endpointId: self.endpointId,
                            Svix.API.Ingest.Source.Endpoint.Transformation.Request.Update(code: code, enabled: enabled, variables: variables)
                        )
                    }
                }
            }
        }
    }
}
