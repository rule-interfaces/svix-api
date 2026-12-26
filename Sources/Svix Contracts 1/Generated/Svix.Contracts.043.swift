public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts1.App.Endpoint.Connector {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth: Oauth.Interface, Sendable {
        public protocol Interface {
            var hubspot: SvixContracts1.App.Endpoint.Connector.Oauth.Hubspot { get }
        }
    }
}

extension SvixContracts1.App.Endpoint.Connector.Oauth: HTTP.Interface {}
