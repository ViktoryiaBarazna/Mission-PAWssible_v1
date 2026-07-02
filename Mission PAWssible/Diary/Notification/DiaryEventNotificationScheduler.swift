//  DiaryEventNotificationScheduler.swift
//  Mission PAWssible
//  Планирование локальных push-напоминаний о событиях журнала.

import Foundation
import UserNotifications

final class DiaryEventNotificationScheduler {

    // Kept for backward compatibility with pending notification identifiers.
    private static let identifierPrefix = "calendarEventReminder."
    private static let fingerprintDefaultsKey = "calendarEventNotificationsFingerprint"
    private static let minimumLeadTime: TimeInterval = 30

    /// Перепланирует уведомления только если изменился список событий или передан `force`.
    static func rescheduleAllEvents(force: Bool = false) {
        let events = SessionStorage.diaryEvents()
        let fingerprint = eventsFingerprint(events)

        if !force, fingerprint == storedFingerprint() { return }

        cancelAllPending {
            let now = Date()
            for event in events where !event.isCompleted && event.date > now {
                scheduleNotification(for: event, now: now)
            }
            saveFingerprint(fingerprint)
        }
    }

    static func resetFingerprint() {
        UserDefaults.standard.removeObject(forKey: fingerprintDefaultsKey)
    }

    static func cancelAllPending(completion: (() -> Void)? = nil) {
        UNUserNotificationCenter.current().getPendingNotificationRequests { requests in
            let ids = requests.map(\.identifier).filter { $0.hasPrefix(identifierPrefix) }
            UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: ids)
            DispatchQueue.main.async { completion?() }
        }
    }

    private static func scheduleNotification(for event: DiaryEvent, now: Date) {
        guard event.date.timeIntervalSince(now) >= minimumLeadTime else { return }

        let content = UNMutableNotificationContent()
        content.title = "notification_event_title".localized
        content.body = notificationBody(for: event)
        content.sound = .default

        let components = Calendar.current.dateComponents(
            [.year, .month, .day, .hour, .minute],
            from: event.date
        )
        let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: false)
        let request = UNNotificationRequest(
            identifier: "\(identifierPrefix)\(event.id.uuidString)",
            content: content,
            trigger: trigger
        )

        UNUserNotificationCenter.current().add(request)
    }

    private static func notificationBody(for event: DiaryEvent) -> String {
        let formatter = DateFormatter()
        formatter.locale = Locale.current
        formatter.dateFormat = "HH:mm"
        let time = formatter.string(from: event.date)

        let petName = event.petName.trimmingCharacters(in: .whitespacesAndNewlines)
        let eventLabel = petName.isEmpty
            ? event.title
            : "notification_event_with_pet".localized(petName, event.title)

        return "notification_event_at_start".localized(time, eventLabel)
    }

    private static func eventsFingerprint(_ events: [DiaryEvent]) -> String {
        events
            .sorted { $0.id.uuidString < $1.id.uuidString }
            .map { "\($0.id.uuidString)|\($0.date.timeIntervalSince1970)|\($0.isCompleted)" }
            .joined(separator: ";")
    }

    private static func storedFingerprint() -> String? {
        UserDefaults.standard.string(forKey: fingerprintDefaultsKey)
    }

    private static func saveFingerprint(_ fingerprint: String) {
        UserDefaults.standard.set(fingerprint, forKey: fingerprintDefaultsKey)
    }
}
