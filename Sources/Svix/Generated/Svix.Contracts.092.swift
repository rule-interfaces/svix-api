public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Svix.API.App.Destination {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PollingEndpoint: PollingEndpoint.Interface, Sendable {
        public protocol Interface {
            var token: Svix.API.App.Destination.PollingEndpoint.Token { get }
        }
    }
}

extension Svix.API.App.Destination.PollingEndpoint: HTTP.Interface {}
