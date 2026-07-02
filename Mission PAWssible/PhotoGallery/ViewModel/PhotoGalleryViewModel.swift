//  PhotoGalleryViewModel.swift
//  Mission PAWssible
//  Логика галереи: список фото, избранное, режим отображения.

import UIKit

protocol PhotoGalleryViewModelLogic: AnyObject {
    var photos: Bindable<[GalleryPhotoItem]> { get }
    var mode: PhotoGalleryMode { get }

    func viewWillAppearRefresh()
    func photo(at index: Int) -> UIImage?
    func rowCount() -> Int
    func itemsForRow(at row: Int) -> [GalleryGridItem]
    func toggleFavorite(at index: Int)
}

final class PhotoGalleryViewModel: PhotoGalleryViewModelLogic {

    // MARK: - Output
    let photos: Bindable<[GalleryPhotoItem]>
    let mode: PhotoGalleryMode

    // MARK: - Init
    init(mode: PhotoGalleryMode = .all) {
        self.mode = mode
        self.photos = Bindable([])
    }

    // MARK: - Input
    func viewWillAppearRefresh() {
        reloadPhotos()
    }

    func photo(at index: Int) -> UIImage? {
        guard photos.value.indices.contains(index) else { return nil }
        return photos.value[index].image
    }

    func rowCount() -> Int {
        let count = photos.value.count
        guard count > 0 else { return 0 }
        return Int(ceil(Double(count) / 3.0))
    }

    func itemsForRow(at row: Int) -> [GalleryGridItem] {
        let startIndex = row * 3
        var items: [GalleryGridItem] = []

        for offset in 0..<3 {
            let index = startIndex + offset
            guard photos.value.indices.contains(index) else { break }

            let item = photos.value[index]
            items.append(
                GalleryGridItem(
                    image: item.image,
                    showsFavoriteBadge: SessionStorage.isGalleryPhotoFavorite(at: item.globalIndex),
                    photoIndex: item.globalIndex
                )
            )
        }

        return items
    }

    func toggleFavorite(at index: Int) {
        guard photos.value.indices.contains(index) else { return }
        let globalIndex = photos.value[index].globalIndex
        SessionStorage.toggleGalleryPhotoFavorite(at: globalIndex)
        let isFavorite = SessionStorage.isGalleryPhotoFavorite(at: globalIndex)
        AnalyticsService.log("gallery_favorite_toggle", parameters: [
            "is_favorite": isFavorite,
        ])
        reloadPhotos()
    }

    // MARK: - Private
    private func reloadPhotos() {
        switch mode {
        case .all:
            photos.value = SessionStorage.galleryImages().enumerated().map {
                GalleryPhotoItem(image: $0.element, globalIndex: $0.offset)
            }
        case .favorites:
            photos.value = SessionStorage.galleryFavoritePhotos().map {
                GalleryPhotoItem(image: $0.image, globalIndex: $0.index)
            }
        }
    }
}
