public import HTTP
public import HTTP_Router_Interface
public import Interface

extension SvixContracts2.EventType {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct List: List.Interface, Sendable {
        public protocol Interface {
            var all: SvixContracts2.EventType.List.All { get }
        }
    }
}

extension SvixContracts2.EventType.List: HTTP.Interface {}
