public import HTTP
public import HTTP_Router_Interface
public import Interface

extension Svix.API.Stream.Transformations {
    @Interface(inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V2: V2.Interface, Sendable {
        public protocol Interface {
            var simulate: Svix.API.Stream.Transformations.V2.Simulate { get }
        }
    }
}

extension Svix.API.Stream.Transformations.V2: HTTP.Interface {}
