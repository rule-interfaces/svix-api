public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Svix.API.Ingest.Source {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            var rotate: Svix.API.Ingest.Source.Token.Rotate { get }
        }
    }
}

extension Svix.API.Ingest.Source.Token: HTTP.Interface {}
