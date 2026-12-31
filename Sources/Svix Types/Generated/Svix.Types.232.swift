import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleCloudPubSubConfigOut: Hashable, Sendable, JSON.Coded {
        @Named("projectId")
        public var projectId: String
        @Named("topicId")
        public var topicId: String

        public init(projectId: String, topicId: String) {
            self.projectId = projectId
            self.topicId = topicId
        }
    }
}
