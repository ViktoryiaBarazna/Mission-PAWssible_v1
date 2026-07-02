//  DiaryViewModel.swift
//  Mission PAWssible
//  Логика экрана журнала.

import Foundation

protocol DiaryViewModelLogic: AnyObject {
    var filteredEvents: Bindable<[DiaryEvent]> { get }
    var selectedCategory: Bindable<DiaryEventCategory?> { get }
    var selectedPetName: Bindable<String?> { get }
    var sortNewestFirst: Bindable<Bool> { get }

    func refresh()
    func selectCategory(_ category: DiaryEventCategory?)
    func selectPet(_ name: String?)
    func toggleSortOrder()
    func addEvent(title: String, details: String, date: Date, category: DiaryEventCategory, petName: String) -> Bool
    func updateEvent(id: UUID, title: String, details: String, date: Date,
        category: DiaryEventCategory, petName: String) -> Bool
    func deleteEvent(id: UUID)
    func availablePetNames() -> [String]
    func containsEvent(id: UUID) -> Bool
    var hasAnyEvents: Bool { get }
}

final class DiaryViewModel: DiaryViewModelLogic {

    // MARK: - Output
    let filteredEvents = Bindable<[DiaryEvent]>([])
    let selectedCategory = Bindable<DiaryEventCategory?>(nil)
    let selectedPetName = Bindable<String?>(nil)
    let sortNewestFirst = Bindable(true)

    // MARK: - Private
    private var allEvents: [DiaryEvent] = []

    // MARK: - Input
    func refresh() {
        allEvents = SessionStorage.diaryEvents()
        applyFilters()
    }

    func selectCategory(_ category: DiaryEventCategory?) {
        selectedCategory.value = category
        AnalyticsService.log("diary_filter_category", parameters: [
            "category": category?.rawValue ?? "all",
        ])
        applyFilters()
    }

    func selectPet(_ name: String?) {
        selectedPetName.value = name
        let trimmed = name?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
        AnalyticsService.log("diary_filter_pet", parameters: [
            "has_selection": !trimmed.isEmpty,
        ])
        applyFilters()
    }

    func toggleSortOrder() {
        sortNewestFirst.value.toggle()
        AnalyticsService.log("diary_sort_change", parameters: [
            "order": sortNewestFirst.value ? "newest" : "oldest",
        ])
        applyFilters()
    }

    /// @discardableResult — Bool можно не проверять: вызов без `if`/`=` не даст warning.
    @discardableResult
    func addEvent(title: String, details: String, date: Date, category: DiaryEventCategory, petName: String) -> Bool {
        guard let input = validatedEventInput(title: title, details: details, petName: petName) else {
            return false
        }

        let event = DiaryEvent(
            date: date,
            title: input.title,
            details: input.details,
            category: category,
            petName: input.petName
        )
        DiaryEventService.append(event)
        AnalyticsService.log("diary_event_add", parameters: [
            "category": category.rawValue,
            "has_details": !input.details.isEmpty,
            "has_pet": !input.petName.isEmpty,
        ])
        refresh()
        return true
    }

    /// @discardableResult — Bool можно не проверять: вызов без `if`/`=` не даст warning.
    @discardableResult
    func updateEvent(id: UUID, title: String, details: String, date: Date, category: DiaryEventCategory, petName: String) -> Bool {
        guard var event = allEvents.first(where: { $0.id == id }), !event.isCompleted else { return false }
        guard let input = validatedEventInput(title: title, details: details, petName: petName) else {
            return false
        }

        event.date = date
        event.title = input.title
        event.details = input.details
        event.category = category
        event.petName = input.petName

        DiaryEventService.update(event)
        AnalyticsService.log("diary_event_update", parameters: [
            "category": category.rawValue,
        ])
        refresh()
        return true
    }

    func deleteEvent(id: UUID) {
        let category = allEvents.first(where: { $0.id == id })?.category.rawValue ?? "unknown"
        DiaryEventService.delete(id: id)
        AnalyticsService.log("diary_event_delete", parameters: [
            "category": category,
        ])
        refresh()
    }

    func availablePetNames() -> [String] {
        let savedNames = SessionStorage.savedPets()
            .map(\.name)
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }

        let eventNames = allEvents
            .map(\.petName)
            .map { $0.trimmingCharacters(in: .whitespacesAndNewlines) }
            .filter { !$0.isEmpty }

        var seen = Set<String>()
        return (savedNames + eventNames).filter { seen.insert($0).inserted }
    }

    func containsEvent(id: UUID) -> Bool {
        allEvents.contains { $0.id == id }
    }

    var hasAnyEvents: Bool {
        !allEvents.isEmpty
    }

    // MARK: - Private
    private struct ValidatedEventInput {
        let title: String
        let details: String
        let petName: String
    }

    private func validatedEventInput(title: String, details: String, petName: String) -> ValidatedEventInput? {
        let trimmedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedPetName = petName.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedDetails = details.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmedTitle.isEmpty else { return nil }

        let savedPets = SessionStorage.savedPets()
        if !savedPets.isEmpty && trimmedPetName.isEmpty {
            return nil
        }

        return ValidatedEventInput(title: trimmedTitle, details: trimmedDetails, petName: trimmedPetName)
    }

    private func applyFilters() {
        var events = allEvents

        if let category = selectedCategory.value {
            events = events.filter { $0.category == category }
        }

        if let petName = selectedPetName.value {
            let trimmed = petName.trimmingCharacters(in: .whitespacesAndNewlines)
            if !trimmed.isEmpty {
                events = events.filter {
                    $0.petName.trimmingCharacters(in: .whitespacesAndNewlines) == trimmed
                }
            }
        }

        events.sort { lhs, rhs in
            sortNewestFirst.value ? lhs.date > rhs.date : lhs.date < rhs.date
        }

        filteredEvents.value = events
    }
}
