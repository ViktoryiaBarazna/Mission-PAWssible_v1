//  PhotoGalleryStyling.swift
//  Mission PAWssible
//  Стили галереи: заголовок, ячейки сетки, полноэкранный просмотр.

import UIKit

enum PhotoGalleryStyling {

    // MARK: - Table configuration

    static func configureGalleryTable(
        _ tableView: UITableView,
        dataSource: UITableViewDataSource & UITableViewDelegate
    ) {
        tableView.configureAsPlainList()
        tableView.configureWithViewController(dataSource)
        tableView.registerCells(PhotoGalleryRowTableViewCell.self)
    }

    // MARK: - Header

    static func styleSectionTitleLabel(_ label: UILabel) {
        label.font = .systemFont(ofSize: 12, weight: .medium)
        label.textColor = ViewPalette.secondaryText
    }

    static func styleFavoritesLinkButton(_ button: UIButton, title: String) {
        button.setTitle(title, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 14, weight: .medium)
        button.setTitleColor(ViewPalette.accentGreen, for: .normal)
    }

    // MARK: - Grid photo slot

    static func styleGridPhotoImageView(_ imageView: UIImageView) {
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 12
        imageView.contentMode = .scaleAspectFill
        imageView.backgroundColor = ViewPalette.secondaryButtonBackground
    }

    static func styleFavoriteBadge(_ badge: UIView, starView: UIImageView) {
        badge.backgroundColor = ViewPalette.accentGreen
        badge.layer.cornerRadius = 11
        badge.clipsToBounds = true

        starView.image = UIImage(
            systemName: "star.fill",
            withConfiguration: UIImage.SymbolConfiguration(pointSize: 10, weight: .medium)
        )
        starView.tintColor = .white
    }

    // MARK: - Full screen

    static func styleFullScreenPhoto(_ imageView: UIImageView, image: UIImage) {
        imageView.image = image
        imageView.contentMode = .scaleAspectFit
    }
}
