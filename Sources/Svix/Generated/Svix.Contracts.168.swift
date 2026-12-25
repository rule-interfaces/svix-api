public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Svix.API {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ingest: Ingest.Interface, Sendable {
        public protocol Interface {
            var source: Svix.API.Ingest.Source { get }
        }
    }
}

extension Svix.API.Ingest: HTTP.Interface {}
