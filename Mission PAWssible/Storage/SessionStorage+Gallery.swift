//  SessionStorage+Gallery.swift
//  Mission PAWssible
//  Сохранение и чтение фото галереи и избранного.

import Foundation
import UIKit

extension SessionStorage {

    // MARK: - Read

    /// JPEG-данные всех фото галереи.
    static func galleryPhotoData() -> [Data] {
        guard let email = currentUserEmail else { return [] }
        return loadJSON([Data].self, key: galleryPhotosKey(email: email)) ?? []
    }

    /// Фото галереи как UIImage.
    static func galleryImages() -> [UIImage] {
        galleryPhotoData().compactMap { UIImage(data: $0) }
    }

    /// true — фото с этим индексом в избранном.
    static func isGalleryPhotoFavorite(at index: Int) -> Bool {
        favoritePhotoIndices().contains(index)
    }

    /// Избранные фото: индекс + картинка.
    static func galleryFavoritePhotos() -> [(index: Int, image: UIImage)] {
        let photos = galleryPhotoData()

        return favoritePhotoIndices()
            .sorted()
            .compactMap { index in
                guard photos.indices.contains(index),
                      let image = UIImage(data: photos[index]) else { return nil }
                return (index, image)
            }
    }

    // MARK: - Write

    /// Добавляет новое фото в галерею.
    static func appendGalleryPhoto(_ image: UIImage) {
        guard let email = currentUserEmail,
              let jpegData = jpegData(from: image) else { return }

        var photos = galleryPhotoData()
        photos.append(jpegData)
        saveJSON(photos, key: galleryPhotosKey(email: email))
    }

    /// Переключает избранное для фото. Возвращает новое состояние.
    /// @discardableResult — Bool можно не проверять: вызов без `if`/`=` не даст warning.
    @discardableResult
    static func toggleGalleryPhotoFavorite(at index: Int) -> Bool {
        guard let email = currentUserEmail,
              galleryPhotoData().indices.contains(index) else { return false }

        var favorites = favoritePhotoIndices()
        let isFavorite: Bool
        if favorites.contains(index) {
            favorites.remove(index)
            isFavorite = false
        } else {
            favorites.insert(index)
            isFavorite = true
        }
        saveJSON(Array(favorites), key: galleryFavoritesKey(email: email))
        return isFavorite
    }

    // MARK: - Private

    private static func galleryPhotosKey(email: String) -> String {
        userKey(SessionStorageKeys.Prefix.galleryPhotos, email: email)
    }

    private static func galleryFavoritesKey(email: String) -> String {
        userKey(SessionStorageKeys.Prefix.galleryFavorites, email: email)
    }

    private static func favoritePhotoIndices() -> Set<Int> {
        guard let email = currentUserEmail,
              let indices = loadJSON([Int].self, key: galleryFavoritesKey(email: email)) else {
            return []
        }
        return Set(indices)
    }
}
