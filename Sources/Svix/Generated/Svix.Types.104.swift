import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EndpointAttemptStatisticsResponse: Hashable, Sendable, JSON.Coded {
        @Named("startDate")
        public var startDate: String
        @Named("endDate")
        public var endDate: String
        public var period: Svix.EndpointAttemptStatisticsResponse.Period
        public var data: Svix.EndpointAttemptStatisticsData

        public init(startDate: String, endDate: String, period: Svix.EndpointAttemptStatisticsResponse.Period, data: Svix.EndpointAttemptStatisticsData) {
            self.startDate = startDate
            self.endDate = endDate
            self.period = period
            self.data = data
        }
    }
}

extension Svix.EndpointAttemptStatisticsResponse {
    public enum Period: Hashable, Sendable, JSON.Coded, RawRepresentable {
        case oneDay
        case oneHour
        case fiveMinutes
        case other(String)
        public init(rawValue: String) {
            self =
                switch rawValue {
                case "OneDay": .oneDay
                case "OneHour": .oneHour
                case "FiveMinutes": .fiveMinutes
                default: .other(rawValue)
                }
        }
        public var rawValue: String {
            switch self {
            case .oneDay: "OneDay"
            case .oneHour: "OneHour"
            case .fiveMinutes: "FiveMinutes"
            case .other(let value): value
            }
        }
    }
}
