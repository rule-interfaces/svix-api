public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ElasticSearchSimulatedDocument: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var document: JSON

        public init(id: String, document: JSON) {
            self.id = id
            self.document = document
        }
    }
}
