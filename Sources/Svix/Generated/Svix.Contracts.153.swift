public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Svix.API.Connector {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth: Oauth.Interface, Sendable {
        public protocol Interface {
            var slack: Svix.API.Connector.Oauth.Slack { get }
            var discord: Svix.API.Connector.Oauth.Discord { get }
            var hubspot: Svix.API.Connector.Oauth.Hubspot { get }
        }
    }
}

extension Svix.API.Connector.Oauth: HTTP.Interface {}
