//  NotificationHistoryService.swift
//  Mission PAWssible
//  Сохранение и синхронизация истории доставленных уведомлений.

import Foundation
import UserNotifications

final class NotificationHistoryService {

    static let shared = NotificationHistoryService()

    private let maxStoredRecords = 100
    private let deduplicationWindow: TimeInterval = 60

    private init() {}

    func record(_ notification: UNNotification) {
        let record = AppNotificationRecord(notification: notification)
        appendIfNeeded(record)
    }

    func syncDeliveredNotifications(completion: (() -> Void)? = nil) {
        UNUserNotificationCenter.current().getDeliveredNotifications { notifications in
            notifications.forEach { self.recordIfUnique($0) }
            DispatchQueue.main.async {
                completion?()
            }
        }
    }

    func allRecords() -> [AppNotificationRecord] {
        SessionStorage.notificationHistory()
    }

    func clearAll() {
        SessionStorage.clearNotificationHistory()
    }

    private func recordIfUnique(_ notification: UNNotification) {
        let record = AppNotificationRecord(notification: notification)
        appendIfNeeded(record)
    }

    private func appendIfNeeded(_ record: AppNotificationRecord) {
        var records = SessionStorage.notificationHistory()

        let isDuplicate = records.contains { existing in
            existing.sourceIdentifier == record.sourceIdentifier
                && abs(existing.receivedAt.timeIntervalSince(record.receivedAt)) < deduplicationWindow
        }
        guard !isDuplicate else { return }

        records.insert(record, at: 0)
        if records.count > maxStoredRecords {
            records = Array(records.prefix(maxStoredRecords))
        }
        SessionStorage.persistNotificationHistory(records)
    }
}
