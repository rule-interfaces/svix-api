public import Svix_Contracts_2
public import Svix_Types

extension Svix.Path.Stream.Transformations.V2 {
    public struct Simulate: Sendable {
        package let contract: SvixContracts.API
    }
}

extension Svix.Path.Stream.Transformations.V2 {
    public var simulate: Svix.Path.Stream.Transformations.V2.Simulate { .init(contract: contract) }
}

extension Svix.Path.Stream.Transformations.V2.Simulate {
    public func create(
        _ headers: SvixContracts2.Stream.Transformations.V2.Simulate.Request.CreateHeaders,
        _ request: SvixContracts2.Stream.Transformations.V2.Simulate.Request.Create
    ) async throws(Svix.Failure) -> Svix.StreamTransformationSimulateV2Out {
        try await self.contract.stream.transformations.v2.simulate.create(headers, request)
    }
}
