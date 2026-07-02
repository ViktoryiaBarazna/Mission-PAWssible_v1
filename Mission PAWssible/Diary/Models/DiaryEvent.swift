//  DiaryEvent.swift
//  Mission PAWssible
//  Модель события журнала (название, дата, питомец, статус).

import Foundation

struct DiaryEvent: Codable, Equatable, Identifiable {
    let id: UUID
    var date: Date
    var title: String
    var details: String
    var category: DiaryEventCategory
    var petName: String
    var isCompleted: Bool

    var isOverdue: Bool {
        !isCompleted && date < Date()
    }

    init(
        id: UUID = UUID(),
        date: Date,
        title: String,
        details: String,
        category: DiaryEventCategory,
        petName: String = "",
        isCompleted: Bool = false
    ) {
        self.id = id
        self.date = date
        self.title = title
        self.details = details
        self.category = category
        self.petName = petName
        self.isCompleted = isCompleted
    }
}
