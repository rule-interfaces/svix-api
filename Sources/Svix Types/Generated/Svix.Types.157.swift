public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamTransformationSimulateOut: Hashable, Sendable, JSON.Coded {
        public var output: JSON

        public init(output: JSON) {
            self.output = output
        }
    }
}
