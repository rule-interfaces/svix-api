public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ingest: Ingest.Interface, Sendable {
        public protocol Interface {
            var source: SvixContracts2.Ingest.Source { get }
        }
    }
}

extension SvixContracts2.Ingest: HTTP.Interface {}
