public import Svix_Types

extension Svix.Path.AppStep.Attempt {
    public struct Msg: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
    }
}

extension Svix.Path.AppStep.Attempt {
    public var msg: Svix.Path.AppStep.Attempt.Msg { .init(contract: contract, appId: appId) }
}
