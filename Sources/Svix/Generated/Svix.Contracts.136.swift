public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Svix.API.Stream {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PollingEndpoint: PollingEndpoint.Interface, Sendable {
        public protocol Interface {
            var consumer: Svix.API.Stream.PollingEndpoint.Consumer { get }
        }
    }
}

extension Svix.API.Stream.PollingEndpoint: HTTP.Interface {}
