public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Svix.API.App {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Stats: Stats.Interface, Sendable {
        public protocol Interface {
            var countActive: Svix.API.App.Stats.CountActive { get }
            var attempts: Svix.API.App.Stats.Attempts { get }
        }
    }
}

extension Svix.API.App.Stats: HTTP.Interface {}
