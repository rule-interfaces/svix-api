extension Svix.Path {
    public struct Stream: Sendable {
        let contract: Svix.API
        public var eventType: Svix.Path.Stream.EventType { .init(contract: contract) }
        public var transformations: Svix.Path.Stream.Transformations { .init(contract: contract) }
        public func get(limit: Int64? = nil, iterator: String? = nil, order: Svix.API.Stream.Request.GetQueryQuery.Order? = nil) async throws(Svix.Failure) -> Svix.ListResponseStreamOut {
            try await self.contract.stream.get(Svix.API.Stream.Request.GetQueryQuery(limit: limit, iterator: iterator, order: order))
        }
        public func create(_ headers: Svix.API.Stream.Request.CreateHeaders, _ request: Svix.API.Stream.Request.Create) async throws(Svix.Failure) -> Svix.StreamOut {
            try await self.contract.stream.create(headers, request)
        }

        public struct EventType: Sendable {
            let contract: Svix.API
            public func callAsFunction(_ name: String) -> Svix.Path.Stream.EventType.Item { .init(contract: contract, name: name) }
            public func get(
                limit: Int64? = nil,
                iterator: String? = nil,
                order: Svix.API.Stream.EventType.Request.GetQueryQuery.Order? = nil,
                includeArchived: Bool? = nil,
                archiveStatus: Svix.API.Stream.EventType.Request.GetQueryQuery.ArchiveStatus? = nil
            ) async throws(Svix.Failure) -> Svix.ListResponseStreamEventTypeOut {
                try await self.contract.stream.eventType.get(
                    Svix.API.Stream.EventType.Request.GetQueryQuery(limit: limit, iterator: iterator, order: order, includeArchived: includeArchived, archiveStatus: archiveStatus)
                )
            }
            public func create(_ headers: Svix.API.Stream.EventType.Request.CreateHeaders, _ request: Svix.API.Stream.EventType.Request.Create) async throws(Svix.Failure) -> Svix.StreamEventTypeOut {
                try await self.contract.stream.eventType.create(headers, request)
            }

            public struct Item: Sendable {
                let contract: Svix.API
                let name: String
                public func get() async throws(Svix.Failure) -> Svix.StreamEventTypeOut { try await self.contract.stream.eventType.get(name: self.name) }
                public func replace(
                    name: String,
                    description: String? = nil,
                    featureFlags: [String]? = nil,
                    deprecated: Bool? = nil,
                    archived: Bool? = nil
                ) async throws(Svix.Failure) -> Svix.StreamEventTypeOut {
                    try await self.contract.stream.eventType.replace(
                        name: self.name,
                        Svix.API.Stream.EventType.Request.Replace(name: name, description: description, featureFlags: featureFlags, deprecated: deprecated, archived: archived)
                    )
                }
                public func update(description: String? = nil, featureFlags: [String]? = nil, deprecated: Bool? = nil, archived: Bool? = nil) async throws(Svix.Failure) -> Svix.StreamEventTypeOut {
                    try await self.contract.stream.eventType.update(
                        name: self.name,
                        Svix.API.Stream.EventType.Request.Update(description: description, featureFlags: featureFlags, deprecated: deprecated, archived: archived)
                    )
                }
                public func delete(expunge: Bool? = nil) async throws(Svix.Failure) {
                    try await self.contract.stream.eventType.delete(name: self.name, Svix.API.Stream.EventType.Request.DeleteQuery(expunge: expunge))
                }
            }
        }

        public struct Transformations: Sendable {
            let contract: Svix.API
            public var simulate: Svix.Path.Stream.Transformations.Simulate { .init(contract: contract) }
            public var v2: Svix.Path.Stream.Transformations.V2 { .init(contract: contract) }

            public struct Simulate: Sendable {
                let contract: Svix.API
                public func create(
                    _ headers: Svix.API.Stream.Transformations.Simulate.Request.CreateHeaders,
                    _ request: Svix.API.Stream.Transformations.Simulate.Request.Create
                ) async throws(Svix.Failure) -> Svix.StreamTransformationSimulateOut { try await self.contract.stream.transformations.simulate.create(headers, request) }
            }

            public struct V2: Sendable {
                let contract: Svix.API
                public var simulate: Svix.Path.Stream.Transformations.V2.Simulate { .init(contract: contract) }

                public struct Simulate: Sendable {
                    let contract: Svix.API
                    public func create(
                        _ headers: Svix.API.Stream.Transformations.V2.Simulate.Request.CreateHeaders,
                        _ request: Svix.API.Stream.Transformations.V2.Simulate.Request.Create
                    ) async throws(Svix.Failure) -> Svix.StreamTransformationSimulateV2Out { try await self.contract.stream.transformations.v2.simulate.create(headers, request) }
                }
            }
        }
    }
}
