extension Svix.Path {
    public struct Environment: Sendable {
        let contract: Svix.API
        public var settings: Svix.Path.Environment.Settings { .init(contract: contract) }
        public var export: Svix.Path.Environment.Export { .init(contract: contract) }
        public var `import`: Svix.Path.Environment.Import { .init(contract: contract) }

        public struct Settings: Sendable {
            let contract: Svix.API
            public func get() async throws(Svix.Failure) -> Svix.EnvironmentSettingsOut { try await self.contract.environment.settings.get() }
        }

        public struct Export: Sendable {
            let contract: Svix.API
            public func create(idempotencyKey: String? = nil) async throws(Svix.Failure) -> Svix.EnvironmentOut {
                try await self.contract.environment.export.create(Svix.API.Environment.Export.Request.CreateHeaders(idempotencyKey: idempotencyKey))
            }
        }

        public struct Import: Sendable {
            let contract: Svix.API
            public func create(_ headers: Svix.API.Environment.Import.Request.CreateHeaders, _ request: Svix.API.Environment.Import.Request.Create) async throws(Svix.Failure) {
                try await self.contract.environment.`import`.create(headers, request)
            }
        }
    }
}
