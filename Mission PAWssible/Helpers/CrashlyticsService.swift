//  CrashlyticsService.swift
//  Mission PAWssible

enum CrashlyticsService {
    static func triggerTestCrash() {
        fatalError("Crashlytics test crash")
    }
}
