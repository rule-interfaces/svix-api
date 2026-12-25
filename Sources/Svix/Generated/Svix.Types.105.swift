import Coder_Macros
public import JSON
public import JSON_Macros

extension Svix {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttemptStatisticsResponse: Hashable, Sendable, JSON.Coded {
        @Named("startDate")
        public var startDate: String
        @Named("endDate")
        public var endDate: String
        public var period: Svix.AttemptStatisticsResponse.Period
        public var data: Svix.AttemptStatisticsData

        public init(startDate: String, endDate: String, period: Svix.AttemptStatisticsResponse.Period, data: Svix.AttemptStatisticsData) {
            self.startDate = startDate
            self.endDate = endDate
            self.period = period
            self.data = data
        }
    }
}

extension Svix.AttemptStatisticsResponse {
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
