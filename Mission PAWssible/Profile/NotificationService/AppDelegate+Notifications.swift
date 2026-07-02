//  AppDelegate+Notifications.swift
//  Mission PAWssible
//  Делегат UNUserNotificationCenter: запись уведомлений в историю.

import UIKit
import UserNotifications

extension AppDelegate: UNUserNotificationCenterDelegate {

    func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        willPresent notification: UNNotification,
        withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void
    ) {
        NotificationHistoryService.shared.record(notification)
        completionHandler([.banner, .sound, .badge])
    }

    func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        didReceive response: UNNotificationResponse,
        withCompletionHandler completionHandler: @escaping () -> Void
    ) {
        NotificationHistoryService.shared.record(response.notification)
        completionHandler()
    }
}
