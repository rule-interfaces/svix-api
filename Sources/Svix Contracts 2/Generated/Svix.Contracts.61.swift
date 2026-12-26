public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts2.Ingest.Source {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            var rotate: SvixContracts2.Ingest.Source.Token.Rotate { get }
        }
    }
}

extension SvixContracts2.Ingest.Source.Token: HTTP.Interface {}
