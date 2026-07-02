//  DiaryEventService.swift
//  Mission PAWssible
//  Изменение событий журнала и перепланирование уведомлений.

import Foundation

enum DiaryEventService {

    static func append(_ event: DiaryEvent) {
        SessionStorage.appendDiaryEvent(event)
        rescheduleNotifications()
    }

    static func update(_ event: DiaryEvent) {
        SessionStorage.updateDiaryEvent(event)
        rescheduleNotifications()
    }

    static func delete(id: UUID) {
        SessionStorage.deleteDiaryEvent(id: id)
        rescheduleNotifications()
    }

    /// @discardableResult — Bool можно не проверять: вызов без `if`/`=` не даст warning.
    @discardableResult
    static func complete(id: UUID) -> Bool {
        guard SessionStorage.completeDiaryEvent(id: id) else { return false }
        rescheduleNotifications()
        return true
    }

    private static func rescheduleNotifications() {
        NotificationService.shared.rescheduleDiaryEventNotificationsIfEnabled(force: true)
    }
}
