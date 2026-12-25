public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Svix.API.Stats {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Endpoint: Endpoint.Interface, Sendable {
        public protocol Interface {
            var count: Svix.API.Stats.Endpoint.Count { get }
        }
    }
}

extension Svix.API.Stats.Endpoint: HTTP.Interface {}
