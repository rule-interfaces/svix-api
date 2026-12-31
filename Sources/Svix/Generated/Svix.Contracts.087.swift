public import Svix_Contracts_2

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
        type: SvixContracts2.Stream.Transformations.V2.Simulate.Request.Create.TypeValue,
        code: String,
        events: [Svix.EventIn],
        idempotencyKey: String? = nil
    ) async throws(Svix.Failure) -> Svix.StreamTransformationSimulateV2Out {
        try await self.contract.stream.transformations.v2.simulate.create(
            SvixContracts2.Stream.Transformations.V2.Simulate.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts2.Stream.Transformations.V2.Simulate.Request.Create(type: type, code: code, events: events)
        )
    }
}
