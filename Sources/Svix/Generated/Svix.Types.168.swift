public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ElasticSearchSimulateOut: Hashable, Sendable, JSON.Coded {
        public var documents: [Svix.ElasticSearchSimulatedDocument]

        public init(documents: [Svix.ElasticSearchSimulatedDocument]) {
            self.documents = documents
        }
    }
}
