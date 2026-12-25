public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Svix {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var auth: Svix.API.Auth { get }
            var management: Svix.API.Management { get }
            var app: Svix.API.App { get }
            var eventType: Svix.API.EventType { get }
            var environment: Svix.API.Environment { get }
            var stats: Svix.API.Stats { get }
            var backgroundTask: Svix.API.BackgroundTask { get }
            var stream: Svix.API.Stream { get }
            var operationalWebhook: Svix.API.OperationalWebhook { get }
            var connector: Svix.API.Connector { get }
            var msg: Svix.API.Msg { get }
            var events: Svix.API.Events { get }
            var health: Svix.API.Health { get }
            var ingest: Svix.API.Ingest { get }
        }
    }
}

extension Svix.API: HTTP.Interface {}
