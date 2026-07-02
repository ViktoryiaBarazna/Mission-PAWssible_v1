//  AppNotificationRecord.swift
//  Mission PAWssible
//  Модель одной записи в истории уведомлений.

import Foundation
import UserNotifications

struct AppNotificationRecord: Codable, Equatable, Identifiable {
    let id: UUID
    let title: String
    let body: String
    let receivedAt: Date
    let sourceIdentifier: String

    init(id: UUID = UUID(), title: String, body: String, receivedAt: Date, sourceIdentifier: String) {
        self.id = id
        self.title = title
        self.body = body
        self.receivedAt = receivedAt
        self.sourceIdentifier = sourceIdentifier
    }

    init(notification: UNNotification) {
        let content = notification.request.content
        self.init(
            title: content.title,
            body: content.body,
            receivedAt: notification.date,
            sourceIdentifier: notification.request.identifier
        )
    }
}
