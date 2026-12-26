public import HTTP
public import HTTP_Router_Interface
public import Interface
public import Svix_Contracts_1
public import Svix_Contracts_2

extension SvixContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var auth: SvixContracts1.Auth { get }
            var management: SvixContracts1.Management { get }
            var app: SvixContracts1.App { get }
            var eventType: SvixContracts2.EventType { get }
            var environment: SvixContracts2.Environment { get }
            var stats: SvixContracts2.Stats { get }
            var backgroundTask: SvixContracts2.BackgroundTask { get }
            var stream: SvixContracts2.Stream { get }
            var operationalWebhook: SvixContracts2.OperationalWebhook { get }
            var connector: SvixContracts2.Connector { get }
            var msg: SvixContracts2.Msg { get }
            var events: SvixContracts2.Events { get }
            var health: SvixContracts2.Health { get }
            var ingest: SvixContracts2.Ingest { get }
        }
    }
}

extension SvixContracts.API: HTTP.Interface {}

extension SvixContracts.API {
    public typealias Auth = SvixContracts1.Auth
}

extension SvixContracts.API {
    public typealias Management = SvixContracts1.Management
}

extension SvixContracts.API {
    public typealias App = SvixContracts1.App
}

extension SvixContracts.API {
    public typealias EventType = SvixContracts2.EventType
}

extension SvixContracts.API {
    public typealias Environment = SvixContracts2.Environment
}

extension SvixContracts.API {
    public typealias Stats = SvixContracts2.Stats
}

extension SvixContracts.API {
    public typealias BackgroundTask = SvixContracts2.BackgroundTask
}

extension SvixContracts.API {
    public typealias Stream = SvixContracts2.Stream
}

extension SvixContracts.API {
    public typealias OperationalWebhook = SvixContracts2.OperationalWebhook
}

extension SvixContracts.API {
    public typealias Connector = SvixContracts2.Connector
}

extension SvixContracts.API {
    public typealias Msg = SvixContracts2.Msg
}

extension SvixContracts.API {
    public typealias Events = SvixContracts2.Events
}

extension SvixContracts.API {
    public typealias Health = SvixContracts2.Health
}

extension SvixContracts.API {
    public typealias Ingest = SvixContracts2.Ingest
}
