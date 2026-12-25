public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Svix.API.App {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PollingEndpoint: PollingEndpoint.Interface, Sendable {
        public protocol Interface {
            var consumer: Svix.API.App.PollingEndpoint.Consumer { get }
        }
    }
}

extension Svix.API.App.PollingEndpoint: HTTP.Interface {}
