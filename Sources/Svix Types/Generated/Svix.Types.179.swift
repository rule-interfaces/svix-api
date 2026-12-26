import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CronConfig: Hashable, Sendable, JSON.Coded {
        public var schedule: String
        public var payload: String
        @Named("contentType")
        public var contentType: String?

        public init(schedule: String, payload: String, contentType: String? = nil) {
            self.schedule = schedule
            self.payload = payload
            self.contentType = contentType
        }
    }
}
