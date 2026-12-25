public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Svix.API.Stream {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Transformations: Transformations.Interface, Sendable {
        public protocol Interface {
            var simulate: Svix.API.Stream.Transformations.Simulate { get }
            var v2: Svix.API.Stream.Transformations.V2 { get }
        }
    }
}

extension Svix.API.Stream.Transformations: HTTP.Interface {}
