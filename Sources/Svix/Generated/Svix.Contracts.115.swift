public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Svix.API.Stats {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Usage: Usage.Interface, Sendable {
        public protocol Interface {
            var eventTypes: Svix.API.Stats.Usage.EventTypes { get }
            var app: Svix.API.Stats.Usage.App { get }
        }
    }
}

extension Svix.API.Stats.Usage: HTTP.Interface {}
