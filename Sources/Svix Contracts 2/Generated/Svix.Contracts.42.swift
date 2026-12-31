public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts2.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transformations: Transformations.Interface, Sendable {
        public protocol Interface {
            var simulate: SvixContracts2.Stream.Transformations.Simulate { get }
            var v2: SvixContracts2.Stream.Transformations.V2 { get }
        }
    }
}

extension SvixContracts2.Stream.Transformations: HTTP.Interface {}
