public import Svix_Contracts_2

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
        type: SvixContracts2.Stream.Transformations.Simulate.Request.Create.TypeValue,
        code: String,
        events: [Svix.EventIn],
        idempotencyKey: String? = nil
    ) async throws(Svix.Failure) -> Svix.StreamTransformationSimulateOut {
        try await self.contract.stream.transformations.simulate.create(
            SvixContracts2.Stream.Transformations.Simulate.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            SvixContracts2.Stream.Transformations.Simulate.Request.Create(type: type, code: code, events: events)
        )
    }
}
