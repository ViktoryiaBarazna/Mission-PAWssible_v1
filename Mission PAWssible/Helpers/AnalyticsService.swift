//  AnalyticsService.swift
//  Mission PAWssible

import FirebaseAnalytics

enum AnalyticsService {
    static func log(_ name: String, parameters: [String: Any]? = nil) {
        Analytics.logEvent(name, parameters: parameters)
    }
}
