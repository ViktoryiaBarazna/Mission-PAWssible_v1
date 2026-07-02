//  PetCardViewModel.swift
//  Mission PAWssible
//  Логика экрана карточки питомца: валидация, сохранение, удаление.

import Foundation
import UIKit

protocol PetCardViewModelLogic: AnyObject {
    var petData: Bindable<PetCardData> { get }
    var canDeletePet: Bool { get }

    func viewDidLoad()
    func viewWillAppearRefresh()
    func saveAvatar(_ image: UIImage)
    func save(field: PetCardInfoField, text: String)
    func savePet() -> PetCardSaveResult
    func deletePet()
}

final class PetCardViewModel: PetCardViewModelLogic {

    // MARK: - Output
    let petData: Bindable<PetCardData>

    var canDeletePet: Bool {
        editIndex != nil
    }

    // MARK: - Private
    private let mode: PetCardMode

    private var editIndex: Int? {
        if case .editExisting(let index) = mode { return index }
        return nil
    }

    // MARK: - Init
    init(mode: PetCardMode) {
        self.mode = mode
        self.petData = Bindable(.empty)
    }

    // MARK: - Input
    func viewDidLoad() {
        switch mode {
        case .createNew:
            petData.value = .empty
        case .editExisting:
            refreshPetDataFromStorage()
        }
    }

    func viewWillAppearRefresh() {
        guard editIndex != nil else { return }
        refreshPetDataFromStorage()
    }

    func saveAvatar(_ image: UIImage) {
        switch mode {
        case .createNew:
            var data = petData.value
            data.avatarImageData = image.jpegData(compressionQuality: 0.85)
            petData.value = data
        case .editExisting(let index):
            var data = SessionStorage.petCardData(at: index) ?? .empty
            data.avatarImageData = image.jpegData(compressionQuality: 0.85)
            SessionStorage.updateSavedPet(at: index, data: data)
            refreshPetDataFromStorage()
        }
    }

    func save(field: PetCardInfoField, text: String) {
        switch mode {
        case .createNew:
            updateDraft(field: field, text: text)
        case .editExisting(let index):
            var data = SessionStorage.petCardData(at: index) ?? .empty
            apply(field: field, text: text, to: &data)
            SessionStorage.updateSavedPet(at: index, data: data)
            refreshPetDataFromStorage()
        }
    }

    func savePet() -> PetCardSaveResult {
        let result: PetCardSaveResult
        switch mode {
        case .createNew:
            result = saveDraftPet()
        case .editExisting(let index):
            result = saveExistingPet(at: index)
        }

        switch result {
        case .success:
            AnalyticsService.log("pet_save", parameters: petSaveParameters())
        case .missingRequiredFields:
            AnalyticsService.log("pet_save_failure", parameters: [
                "mode": petModeName,
            ])
        }
        return result
    }

    func deletePet() {
        guard let index = editIndex else { return }
        SessionStorage.deleteSavedPet(at: index)
        AnalyticsService.log("pet_delete")
    }

    // MARK: - Private
    private var petModeName: String {
        switch mode {
        case .createNew: return "create"
        case .editExisting: return "edit"
        }
    }

    private func petSaveParameters() -> [String: Any] {
        let data = petData.value
        return [
            "mode": petModeName,
            "animal_type": data.animalType.trimmingCharacters(in: .whitespacesAndNewlines),
            "has_avatar": data.avatarImageData != nil,
        ]
    }

    private func refreshPetDataFromStorage() {
        guard let index = editIndex else { return }
        petData.value = SessionStorage.petCardData(at: index) ?? .empty
    }

    private func updateDraft(field: PetCardInfoField, text: String) {
        var data = petData.value
        apply(field: field, text: text, to: &data)
        petData.value = data
    }

    private func apply(field: PetCardInfoField, text: String, to data: inout PetCardData) {
        switch field {
        case .name:
            data.name = String(text.prefix(50))
        case .animalType:
            data.animalType = String(text.prefix(50))
        case .breed:
            data.breed = String(text.prefix(50))
        case .gender:
            data.gender = String(text.prefix(30))
        case .colour:
            data.colour = String(text.prefix(50))
        case .age:
            data.age = String(text.prefix(30))
        case .weight:
            data.weight = String(text.prefix(30))
        case .chipNumber:
            data.chipNumber = sanitizeChipNumber(text)
        case .comment:
            data.comment = String(text.prefix(200))
        }
    }

    private func saveDraftPet() -> PetCardSaveResult {
        let data = petData.value
        guard isValidForSave(data) else { return .missingRequiredFields }

        SessionStorage.appendSavedPet(data)
        petData.value = data
        return .success
    }

    private func saveExistingPet(at index: Int) -> PetCardSaveResult {
        let data = SessionStorage.petCardData(at: index) ?? .empty
        guard isValidForSave(data) else { return .missingRequiredFields }

        SessionStorage.updateSavedPet(at: index, data: data)
        refreshPetDataFromStorage()
        return .success
    }

    private func isValidForSave(_ data: PetCardData) -> Bool {
        let name = data.name.trimmingCharacters(in: .whitespacesAndNewlines)
        let animalType = data.animalType.trimmingCharacters(in: .whitespacesAndNewlines)
        let gender = data.gender.trimmingCharacters(in: .whitespacesAndNewlines)

        return !name.isEmpty
            && !animalType.isEmpty
            && PetGender.from(stored: gender) != nil
    }

    private func sanitizeChipNumber(_ raw: String) -> Int {
        let digits = raw.filter(\.isNumber)
        return Int(digits) ?? 0
    }
}
