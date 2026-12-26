public import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.Stream.Transformations {
    public struct Simulate: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Stream.Transformations {
    public var simulate: Svix.Path.Stream.Transformations.Simulate { .init(contract: contract) }
}

extension Svix.Path.Stream.Transformations.Simulate {
    public func create(
        _ headers: SvixContracts2.Stream.Transformations.Simulate.Request.CreateHeaders,
        _ request: SvixContracts2.Stream.Transformations.Simulate.Request.Create
    ) async throws(Svix.Failure) -> Svix.StreamTransformationSimulateOut {
        try await self.contract.stream.transformations.simulate.create(headers, request)
    }
}
