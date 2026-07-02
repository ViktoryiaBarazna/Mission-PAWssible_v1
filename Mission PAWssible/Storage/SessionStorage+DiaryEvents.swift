//  SessionStorage+DiaryEvents.swift
//  Mission PAWssible
//  Сохранение и чтение событий журнала.

import Foundation

extension SessionStorage {

    // MARK: - Read

    /// Все события журнала, отсортированные по дате.
    static func diaryEvents() -> [DiaryEvent] {
        guard let email = currentUserEmail else { return [] }
        let events = loadJSON([DiaryEvent].self, key: diaryEventsKey(email: email)) ?? []
        return events.sorted { $0.date < $1.date }
    }

    /// Ближайшие невыполненные события (для главной), включая просроченные.
    static func upcomingDiaryEvents(limit: Int = 2) -> [DiaryEvent] {
        diaryEvents()
            .filter { !$0.isCompleted }
            .prefix(limit)
            .map { $0 }
    }

    // MARK: - Write

    static func appendDiaryEvent(_ event: DiaryEvent) {
        guard let email = currentUserEmail else { return }

        var events = diaryEvents()
        events.append(event)
        saveJSON(events, key: diaryEventsKey(email: email))
    }

    static func updateDiaryEvent(_ event: DiaryEvent) {
        guard let email = currentUserEmail else { return }

        var events = diaryEvents()
        guard let index = events.firstIndex(where: { $0.id == event.id }) else { return }
        events[index] = event
        saveJSON(events, key: diaryEventsKey(email: email))
    }

    static func deleteDiaryEvent(id: UUID) {
        guard let email = currentUserEmail else { return }

        var events = diaryEvents()
        events.removeAll { $0.id == id }
        saveJSON(events, key: diaryEventsKey(email: email))
    }

    /// @discardableResult — Bool можно не проверять: вызов без `if`/`=` не даст warning.
    @discardableResult
    static func completeDiaryEvent(id: UUID) -> Bool {
        guard var event = diaryEvents().first(where: { $0.id == id }),
              !event.isCompleted else {
            return false
        }

        event.isCompleted = true
        updateDiaryEvent(event)
        return true
    }

    // MARK: - Private

    private static func diaryEventsKey(email: String) -> String {
        userKey(SessionStorageKeys.Prefix.diaryEvents, email: email)
    }
}
