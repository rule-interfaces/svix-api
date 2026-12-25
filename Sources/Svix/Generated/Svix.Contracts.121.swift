public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Svix.API.Stats {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct App: App.Interface, Sendable {
        public protocol Interface {
            var ep: Svix.API.Stats.App.Ep { get }
            var attempt: Svix.API.Stats.App.Attempt { get }
        }
    }
}

extension Svix.API.Stats.App: HTTP.Interface {}

extension Svix.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            var usage: Svix.API.Stats.Usage { get }
            var endpoint: Svix.API.Stats.Endpoint { get }
            var app: Svix.API.Stats.App { get }
        }
    }
}

extension Svix.API.Stats: HTTP.Interface {}
