//  DiaryNavigationStore.swift
//  Mission PAWssible
//  Хранит id события, к которому нужно перейти при открытии журнала с главного.

import Foundation

enum DiaryNavigationStore {

    private(set) static var shouldPresentAdd = false
    private(set) static var pendingEventID: UUID?

    static func setPendingAdd(_ shouldPresent: Bool) {
        shouldPresentAdd = shouldPresent
    }

    static func setPendingEvent(_ eventID: UUID?) {
        pendingEventID = eventID
    }

    static func consumeShouldPresentAdd() -> Bool {
        defer { shouldPresentAdd = false }
        return shouldPresentAdd
    }

    static func consumePendingEventID() -> UUID? {
        defer { pendingEventID = nil }
        return pendingEventID
    }
}
