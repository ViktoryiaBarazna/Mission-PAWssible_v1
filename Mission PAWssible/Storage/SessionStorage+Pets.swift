//  SessionStorage+Pets.swift
//  Mission PAWssible
//  Сохранение и чтение карточек питомцев.

import Foundation

extension SessionStorage {

    // MARK: - Read

    /// Все сохранённые карточки питомцев текущего пользователя.
    static func savedPets() -> [PetCardData] {
        guard let email = currentUserEmail else { return [] }
        return loadJSON([PetCardData].self, key: petsKey(email: email)) ?? []
    }

    /// Карточка питомца по индексу.
    static func petCardData(at index: Int) -> PetCardData? {
        let pets = savedPets()
        guard pets.indices.contains(index) else { return nil }
        return pets[index]
    }

    // MARK: - Write

    /// Добавляет нового питомца в конец списка.
    static func appendSavedPet(_ data: PetCardData) {
        guard let email = currentUserEmail else { return }

        var pets = savedPets()
        pets.append(data)
        savePets(pets, email: email)
    }

    /// Обновляет питомца по индексу.
    static func updateSavedPet(at index: Int, data: PetCardData) {
        guard let email = currentUserEmail else { return }

        var pets = savedPets()
        guard pets.indices.contains(index) else { return }
        pets[index] = data
        savePets(pets, email: email)
    }

    /// Удаляет питомца по индексу.
    static func deleteSavedPet(at index: Int) {
        guard let email = currentUserEmail else { return }

        var pets = savedPets()
        guard pets.indices.contains(index) else { return }
        pets.remove(at: index)
        savePets(pets, email: email)
    }

    // MARK: - Private

    private static func petsKey(email: String) -> String {
        userKey(SessionStorageKeys.Prefix.savedPets, email: email)
    }

    private static func savePets(_ pets: [PetCardData], email: String) {
        saveJSON(pets, key: petsKey(email: email))
    }
}
