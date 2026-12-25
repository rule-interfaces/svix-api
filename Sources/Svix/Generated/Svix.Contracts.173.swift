extension Svix.Path {
    public struct App: Sendable {
        let contract: Svix.API
        public var stats: Svix.Path.App.Stats { .init(contract: contract) }
        public func get(
            excludeAppsWithNoEndpoints: Bool? = nil,
            excludeAppsWithDisabledEndpoints: Bool? = nil,
            excludeAppsWithSvixPlayEndpoints: Bool? = nil,
            limit: Int64? = nil,
            iterator: String? = nil,
            order: Svix.API.App.Request.GetQueryQuery.Order? = nil
        ) async throws(Svix.Failure) -> Svix.ListResponseApplicationOut {
            try await self.contract.app.get(
                Svix.API.App.Request.GetQueryQuery(
                    excludeAppsWithNoEndpoints: excludeAppsWithNoEndpoints,
                    excludeAppsWithDisabledEndpoints: excludeAppsWithDisabledEndpoints,
                    excludeAppsWithSvixPlayEndpoints: excludeAppsWithSvixPlayEndpoints,
                    limit: limit,
                    iterator: iterator,
                    order: order
                )
            )
        }
        public func create(
            _ query: Svix.API.App.Request.CreateQuery,
            _ headers: Svix.API.App.Request.CreateHeaders,
            _ request: Svix.API.App.Request.Create
        ) async throws(Svix.Failure) -> Svix.ApplicationOut { try await self.contract.app.create(query, headers, request) }

        public struct Stats: Sendable {
            let contract: Svix.API
            public var countActive: Svix.Path.App.Stats.CountActive { .init(contract: contract) }

            public struct CountActive: Sendable {
                let contract: Svix.API
                public func get(excludeSvixPlay: Bool? = nil, excludeDisabled: Bool? = nil) async throws(Svix.Failure) -> Svix.ActiveAppCount {
                    try await self.contract.app.stats.countActive.get(Svix.API.App.Stats.CountActive.Request.GetQuery(excludeSvixPlay: excludeSvixPlay, excludeDisabled: excludeDisabled))
                }
            }
        }
    }
}
