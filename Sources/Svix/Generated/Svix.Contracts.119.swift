public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Svix.API.Stats.App {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ep: Ep.Interface, Sendable {
        public protocol Interface {
            var attempt: Svix.API.Stats.App.Ep.Attempt { get }
        }
    }
}

extension Svix.API.Stats.App.Ep: HTTP.Interface {}
