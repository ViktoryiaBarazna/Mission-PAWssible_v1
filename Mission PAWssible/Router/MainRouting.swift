//  MainRouting.swift
//  Mission PAWssible
//  Протокол навигации с главного экрана.

import Foundation

enum DiaryRoute {
    case list
    case event(UUID)
    case addNew
}

// MARK: - Routing
protocol MainRouting: AnyObject {
    func showDiary(_ mode: DiaryRoute)
    func showPetCard(mode: PetCardMode)
    func showPhotoGallery()
    func showFavoritePhotos()
}
