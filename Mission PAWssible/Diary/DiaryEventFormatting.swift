//  DiaryEventFormatting.swift
//  Mission PAWssible
//  Общее форматирование подзаголовков событий журнала.

import Foundation

enum DiaryEventFormatting {

    static func subtitle(for event: DiaryEvent) -> String {
        let petName = event.petName.trimmingCharacters(in: .whitespacesAndNewlines)
        let dateText = formattedDate(for: event.date)

        if petName.isEmpty {
            return dateText
        }
        return "\(petName) • \(dateText)"
    }

    static func formattedDate(for date: Date) -> String {
        let calendar = Calendar.current
        let hasTime = calendar.component(.hour, from: date) != 0
            || calendar.component(.minute, from: date) != 0

        let formatter = DateFormatter()
        formatter.locale = Locale.current

        if hasTime {
            formatter.setLocalizedDateFormatFromTemplate("dMMMMHHmm")
        } else {
            formatter.setLocalizedDateFormatFromTemplate("dMMMM")
        }

        return formatter.string(from: date)
    }
}
