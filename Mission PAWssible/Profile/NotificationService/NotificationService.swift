//  NotificationService.swift
//  Mission PAWssible
//  Запрос разрешений и управление push-уведомлениями.


import Foundation
import UserNotifications

final class NotificationService {

    // MARK: - Properties
    static let shared = NotificationService()

    private let newsNotificationId = "dailyNotificationNews"

    // MARK: - Init
    private init() {}

    // MARK: - Public
    static func registerDefaultSettings() {
        UserDefaults.standard.register(defaults: [
            ProfileNotification.medications.storageKey: false,
            ProfileNotification.news.storageKey: false,
        ])
    }

    /// Только для нового пользователя: выключить переключатели и отменить запланированные новости.
    static func disableAllForNewUser() {
        let defaults = UserDefaults.standard
        defaults.set(false, forKey: ProfileNotification.medications.storageKey)
        defaults.set(false, forKey: ProfileNotification.news.storageKey)
        shared.cancelNewsNotifications()
        DiaryEventNotificationScheduler.cancelAllPending()
        DiaryEventNotificationScheduler.resetFingerprint()
    }

    func isOn(_ item: ProfileNotification) -> Bool {
        UserDefaults.standard.bool(forKey: item.storageKey)
    }

    // MARK: - Private
    private func setOn(_ item: ProfileNotification, _ enabled: Bool) {
        UserDefaults.standard.set(enabled, forKey: item.storageKey)
    }

    func setNotification(_ item: ProfileNotification, isOn: Bool, completion: @escaping (Bool) -> Void) {
        switch item {
        case .medications:
            setDiaryEventsNotification(isOn: isOn, completion: completion)
        case .news:
            setNewsNotification(isOn: isOn, completion: completion)
        }
    }

    func rescheduleDiaryEventNotificationsIfEnabled(force: Bool = false) {
        guard isOn(.medications) else { return }
        DiaryEventNotificationScheduler.rescheduleAllEvents(force: force)
    }

    func checkPermissionAndScheduleIfNeeded() {
        UNUserNotificationCenter.current().getNotificationSettings { settings in
            DispatchQueue.main.async {
                switch settings.authorizationStatus {
                case .authorized, .provisional:
                    if self.isOn(.news) {
                        self.scheduleNewsNotification()
                    }
                    if self.isOn(.medications) {
                        DiaryEventNotificationScheduler.rescheduleAllEvents()
                    }
                case .denied:
                    if self.isOn(.news) {
                        self.setOn(.news, false)
                        self.removePending(ids: [self.newsNotificationId])
                    }
                    if self.isOn(.medications) {
                        self.setOn(.medications, false)
                        DiaryEventNotificationScheduler.cancelAllPending()
                    }
                case .notDetermined:
                    break
                default:
                    break
                }
            }
        }
    }

    private func setDiaryEventsNotification(isOn: Bool, completion: @escaping (Bool) -> Void) {
        if isOn {
            requestPermission { granted in
                if granted {
                    DiaryEventNotificationScheduler.resetFingerprint()
                    DiaryEventNotificationScheduler.rescheduleAllEvents(force: true)
                    self.setOn(.medications, true)
                } else {
                    self.setOn(.medications, false)
                }
                completion(granted)
            }
        } else {
            DiaryEventNotificationScheduler.cancelAllPending()
            DiaryEventNotificationScheduler.resetFingerprint()
            setOn(.medications, false)
            completion(true)
        }
    }

    private func setNewsNotification(isOn: Bool, completion: @escaping (Bool) -> Void) {
        if isOn {
            requestPermission { granted in
                if granted {
                    self.scheduleNewsNotification()
                    self.setOn(.news, true)
                } else {
                    self.setOn(.news, false)
                }
                completion(granted)
            }
        } else {
            cancelNewsNotifications()
            setOn(.news, false)
            completion(true)
        }
    }

    private func cancelNewsNotifications() {
        removePending(ids: [newsNotificationId])
        UNUserNotificationCenter.current().removeDeliveredNotifications(withIdentifiers: [newsNotificationId])
    }

    private func requestPermission(completion: @escaping (Bool) -> Void) {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, _ in
            DispatchQueue.main.async {
                completion(granted)
            }
        }
    }

    private func scheduleNewsNotification() {
        let content = UNMutableNotificationContent()
        content.title = "notification_title".localized
        content.body = getRandomNewsMessage()
        content.sound = .default
        content.badge = 1

        var dateComponents = DateComponents()
        dateComponents.hour = 19
        dateComponents.minute = 0

        let trigger = UNCalendarNotificationTrigger(dateMatching: dateComponents, repeats: true)
        let request = UNNotificationRequest(identifier: newsNotificationId, content: content, trigger: trigger)

        removePending(ids: [newsNotificationId])
        UNUserNotificationCenter.current().add(request) { error in
            if let error {
                print("Ошибка: \(error.localizedDescription)")
            }
        }
    }

    private func removePending(ids: [String]) {
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: ids)
    }

    private func getRandomNewsMessage() -> String {
        let messages = [
            "notification_message1".localized,
            "notification_message2".localized,
            "notification_message3".localized,
            "notification_message4".localized,
            "notification_message5".localized,
            "notification_message6".localized,
            "notification_message7".localized,
        ]
        return messages.randomElement() ?? "notification_message1".localized
    }
}
