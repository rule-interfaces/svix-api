public import Svix_Types

extension Svix.Path.AppStep.MsgStep {
    public struct Attempt: Sendable {
        package let contract: SvixContracts.API
        package let appId: String
        package let msgId: String
    }
}

extension Svix.Path.AppStep.MsgStep {
    public var attempt: Svix.Path.AppStep.MsgStep.Attempt { .init(contract: contract, appId: appId, msgId: msgId) }
}
