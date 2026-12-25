public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RowsSimulateOut: Hashable, Sendable, JSON.Coded {
        public var rows: [String]

        public init(rows: [String]) {
            self.rows = rows
        }
    }
}
