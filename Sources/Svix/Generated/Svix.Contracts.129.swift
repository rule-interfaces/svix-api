public import Svix_Types

extension Svix.Path.AppStep.Msg {
    public struct Precheck: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.AppStep.Msg {
    public var precheck: Svix.Path.AppStep.Msg.Precheck { .init(contract: contract, appId: appId) }
}
