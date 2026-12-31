public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts2.Connector {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth: Oauth.Interface, Sendable {
        public protocol Interface {
            var slack: SvixContracts2.Connector.Oauth.Slack { get }
            var discord: SvixContracts2.Connector.Oauth.Discord { get }
            var hubspot: SvixContracts2.Connector.Oauth.Hubspot { get }
        }
    }
}

extension SvixContracts2.Connector.Oauth: HTTP.Interface {}
