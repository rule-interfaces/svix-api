public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Svix.API.App {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct McpEvents: McpEvents.Interface, Sendable {
        public protocol Interface {
            var subscribe: Svix.API.App.McpEvents.Subscribe { get }
            var unsubscribe: Svix.API.App.McpEvents.Unsubscribe { get }
        }
    }
}

extension Svix.API.App.McpEvents: HTTP.Interface {}
