extension Svix {
    public struct Path: Sendable {
        let contract: Svix.API
        public var auth: Svix.Path.Auth { .init(contract: contract) }
        public var management: Svix.Path.Management { .init(contract: contract) }
        public var app: Svix.Path.App { .init(contract: contract) }
        public var eventType: Svix.Path.EventType { .init(contract: contract) }
        public var environment: Svix.Path.Environment { .init(contract: contract) }
        public var stats: Svix.Path.Stats { .init(contract: contract) }
        public var backgroundTask: Svix.Path.BackgroundTask { .init(contract: contract) }
        public var stream: Svix.Path.Stream { .init(contract: contract) }
        public var operationalWebhook: Svix.Path.OperationalWebhook { .init(contract: contract) }
        public var connector: Svix.Path.Connector { .init(contract: contract) }
        public var msg: Svix.Path.Msg { .init(contract: contract) }
        public var events: Svix.Path.Events { .init(contract: contract) }
        public var health: Svix.Path.Health { .init(contract: contract) }
        public var ingest: Svix.Path.Ingest { .init(contract: contract) }
        public func app(_ appId: String) -> Svix.Path.AppStep { .init(contract: contract, appId: appId) }
        public func eventType(_ eventTypeName: String) -> Svix.Path.EventTypeStep { .init(contract: contract, eventTypeName: eventTypeName) }
        public func task(_ taskId: String) -> Svix.Path.Task { .init(contract: contract, taskId: taskId) }
        public func stream(_ streamId: String) -> Svix.Path.StreamStep { .init(contract: contract, streamId: streamId) }
        public func connector(_ connectorId: String) -> Svix.Path.ConnectorStep { .init(contract: contract, connectorId: connectorId) }

        public init(_ api: Svix.API) { contract = api }
    }
}
