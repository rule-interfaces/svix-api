extension Svix.Path {
    public struct EventType: Sendable {
        let contract: Svix.API
        public var list: Svix.Path.EventType.List { .init(contract: contract) }
        public var `import`: Svix.Path.EventType.Import { .init(contract: contract) }
        public var export: Svix.Path.EventType.Export { .init(contract: contract) }
        public func get(
            limit: Int64? = nil,
            iterator: String? = nil,
            order: Svix.API.EventType.Request.GetQueryQuery.Order? = nil,
            includeArchived: Bool? = nil,
            archiveStatus: Svix.API.EventType.Request.GetQueryQuery.ArchiveStatus? = nil,
            withContent: Bool? = nil
        ) async throws(Svix.Failure) -> Svix.ListResponseEventTypeOut {
            try await self.contract.eventType.get(
                Svix.API.EventType.Request.GetQueryQuery(limit: limit, iterator: iterator, order: order, includeArchived: includeArchived, archiveStatus: archiveStatus, withContent: withContent)
            )
        }
        public func create(_ headers: Svix.API.EventType.Request.CreateHeaders, _ request: Svix.API.EventType.Request.Create) async throws(Svix.Failure) -> Svix.EventTypeOut {
            try await self.contract.eventType.create(headers, request)
        }

        public struct List: Sendable {
            let contract: Svix.API
            public var all: Svix.Path.EventType.List.All { .init(contract: contract) }

            public struct All: Sendable {
                let contract: Svix.API
                public func get(iterator: String? = nil, archiveStatus: Svix.API.EventType.List.All.Request.GetQuery.ArchiveStatus? = nil) async throws(Svix.Failure) -> Svix.ListResponseEventTypeOut {
                    try await self.contract.eventType.list.all.get(Svix.API.EventType.List.All.Request.GetQuery(iterator: iterator, archiveStatus: archiveStatus))
                }
            }
        }

        public struct Import: Sendable {
            let contract: Svix.API
            public var openapi: Svix.Path.EventType.Import.Openapi { .init(contract: contract) }

            public struct Openapi: Sendable {
                let contract: Svix.API
                public func create(
                    _ headers: Svix.API.EventType.Import.Openapi.Request.CreateHeaders,
                    _ request: Svix.API.EventType.Import.Openapi.Request.Create
                ) async throws(Svix.Failure) -> Svix.EventTypeImportOpenApiOut { try await self.contract.eventType.`import`.openapi.create(headers, request) }
            }
        }

        public struct Export: Sendable {
            let contract: Svix.API
            public var openapi: Svix.Path.EventType.Export.Openapi { .init(contract: contract) }

            public struct Openapi: Sendable {
                let contract: Svix.API
                public func create(idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.ExportEventTypeOut {
                    try await self.contract.eventType.export.openapi.create(Svix.API.EventType.Export.Openapi.Request.CreateHeaders(idempotencyKey: idempotencyKey))
                }
            }
        }
    }
}
