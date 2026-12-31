import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudPubSubConfigIn: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("topicId")
        public var topicId: String
        public var credentials: String

        public init(projectId: String, topicId: String, credentials: String) {
            self.projectId = projectId
            self.topicId = topicId
            self.credentials = credentials
        }
    }
}
